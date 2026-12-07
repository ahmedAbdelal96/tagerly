import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

import '../../core/errors/app_error.dart';
import '../../core/pagination/keyset_page.dart';
import 'database_health.dart';

part 'proof_database.g.dart';

/// Synthetic item table for the disposable database technology proof only.
class ProofItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  IntColumn get stockMilli => integer().withDefault(const Constant(0))();
  IntColumn get balanceMinor => integer().withDefault(const Constant(0))();
}

/// Synthetic idempotency registry proving duplicate-tap & conflict protection.
class ProofOperations extends Table {
  TextColumn get operationId => text()();
  TextColumn get payloadHash => text()();
  TextColumn get resultCode => text()();
  IntColumn get createdAtEpoch => integer()();

  @override
  Set<Column> get primaryKey => {operationId};
}

/// Synthetic ledger table proving foreign keys and keyset-paged indexed reads.
@TableIndex(name: 'idx_proof_ledger_date_id', columns: {#businessDate, #id})
class ProofLedgerEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer().references(ProofItems, #id)();
  TextColumn get operationId =>
      text().references(ProofOperations, #operationId)();
  IntColumn get businessDate => integer()();
  IntColumn get deltaMilli => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
}

/// Isolated, disposable Drift database for Phase 1 technology verification.
///
/// This is NOT the final accounting schema.
@DriftDatabase(tables: [ProofItems, ProofOperations, ProofLedgerEntries])
class ProofDatabase extends _$ProofDatabase {
  ProofDatabase(super.e, {this.isEncrypted = false});

  /// Opens an encrypted [NativeDatabase] using SQLite3MultipleCiphers (`sqlite3mc`).
  ///
  /// Never silently falls back to an unencrypted database.
  factory ProofDatabase.encryptedFile({
    required File file,
    required String passphrase,
    bool runInBackground = true,
  }) {
    if (passphrase.isEmpty) {
      throw const DatabaseFailure(
        'empty_passphrase',
        'Passphrase must not be empty for encrypted database.',
      );
    }

    void configureRawDb(sqlite.Database rawDb) {
      final escaped = passphrase.replaceAll("'", "''");
      rawDb.execute("PRAGMA key = '$escaped';");

      // Verify encryption engine is active and key is accepted; never fall back.
      final cipherRows = rawDb.select('PRAGMA cipher;');
      final cipherName = cipherRows.isNotEmpty
          ? (cipherRows.first.values.first?.toString() ?? '')
          : '';
      if (cipherName.isEmpty) {
        throw const DatabaseFailure(
          'encryption_unavailable',
          'PRAGMA cipher returned empty; sqlite3mc is not active.',
        );
      }

      // Forces header decryption / verification on existing files (throws on wrong key).
      rawDb.select('SELECT count(*) FROM sqlite_master;');

      rawDb.execute('PRAGMA foreign_keys = ON;');
      rawDb.execute('PRAGMA journal_mode = WAL;');
      rawDb.execute('PRAGMA synchronous = FULL;');
    }

    final executor = runInBackground
        ? NativeDatabase.createInBackground(file, setup: configureRawDb)
        : NativeDatabase(file, setup: configureRawDb);

    return ProofDatabase(executor, isEncrypted: true);
  }

  /// Opens an isolated in-memory database for fast deterministic tests.
  factory ProofDatabase.inMemory() {
    return ProofDatabase(
      NativeDatabase.memory(
        setup: (rawDb) {
          rawDb.execute('PRAGMA foreign_keys = ON;');
        },
      ),
      isEncrypted: false,
    );
  }

  final bool isEncrypted;

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(proofLedgerEntries);
        await m.createIndex(idxProofLedgerDateId);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
    },
  );

  /// Queries live SQLite pragmas and returns a [DatabaseHealthSnapshot].
  Future<DatabaseHealthSnapshot> inspectHealth() async {
    try {
      final sqliteVerRow = await customSelect('SELECT sqlite_version() AS v;')
          .getSingle();
      final fkRow = await customSelect('PRAGMA foreign_keys;').getSingle();
      final walRow = await customSelect('PRAGMA journal_mode;').getSingle();
      final syncRow = await customSelect('PRAGMA synchronous;').getSingle();
      final userVerRow = await customSelect('PRAGMA user_version;').getSingle();

      String cipherVer = 'none';
      if (isEncrypted) {
        final cipherRow = await customSelect('PRAGMA cipher;').getSingle();
        cipherVer = cipherRow.data.values.first?.toString() ?? 'unknown';
      }

      return DatabaseHealthSnapshot(
        isReady: true,
        schemaVersion: userVerRow.data.values.first as int,
        sqliteVersion: sqliteVerRow.read<String>('v'),
        cipherVersion: cipherVer,
        journalMode: walRow.data.values.first.toString(),
        synchronousMode: syncRow.data.values.first as int,
        foreignKeysEnabled: (fkRow.data.values.first as int) == 1,
        isEncrypted: isEncrypted,
      );
    } catch (e) {
      return DatabaseHealthSnapshot(
        isReady: false,
        schemaVersion: 0,
        sqliteVersion: 'unknown',
        cipherVersion: 'unknown',
        journalMode: 'unknown',
        synchronousMode: -1,
        foreignKeysEnabled: false,
        isEncrypted: isEncrypted,
        errorDetail: e.toString(),
      );
    }
  }

  /// Executes an atomic synthetic stock adjustment with idempotency and
  /// in-transaction mutable stock validation.
  Future<String> applySyntheticStockDelta({
    required String operationId,
    required String payloadHash,
    required int itemId,
    required int deltaMilli,
    required int businessDate,
    String note = 'synthetic-proof',
  }) async {
    return transaction(() async {
      final existingOp = await (select(
        proofOperations,
      )..where((t) => t.operationId.equals(operationId))).getSingleOrNull();

      if (existingOp != null) {
        if (existingOp.payloadHash != payloadHash) {
          throw IdempotencyConflictFailure(
            operationId,
            'Existing payload hash ${existingOp.payloadHash} != $payloadHash',
          );
        }
        return existingOp.resultCode;
      }

      final item = await (select(
        proofItems,
      )..where((t) => t.id.equals(itemId))).getSingleOrNull();
      if (item == null) {
        throw const ValidationFailure('item_not_found');
      }

      final nextStock = item.stockMilli + deltaMilli;
      if (nextStock < 0) {
        throw const ValidationFailure('insufficient_stock');
      }

      const resultCode = 'APPLIED';
      await into(proofOperations).insert(
        ProofOperationsCompanion.insert(
          operationId: operationId,
          payloadHash: payloadHash,
          resultCode: resultCode,
          createdAtEpoch: DateTime.now().millisecondsSinceEpoch,
        ),
      );

      await (update(proofItems)..where((t) => t.id.equals(itemId))).write(
        ProofItemsCompanion(stockMilli: Value(nextStock)),
      );

      await into(proofLedgerEntries).insert(
        ProofLedgerEntriesCompanion.insert(
          itemId: itemId,
          operationId: operationId,
          businessDate: businessDate,
          deltaMilli: deltaMilli,
          note: Value(note),
        ),
      );

      return resultCode;
    });
  }

  /// Keyset-paginated query ordered by `(businessDate DESC, id DESC)`.
  Future<KeysetPage<ProofLedgerEntry>> fetchLedgerPage({
    KeysetCursor? cursor,
    int limit = 20,
  }) async {
    final query = select(proofLedgerEntries)
      ..orderBy([
        (t) => OrderingTerm.desc(t.businessDate),
        (t) => OrderingTerm.desc(t.id),
      ])
      ..limit(limit + 1);

    if (cursor != null) {
      query.where(
        (t) =>
            t.businessDate.isSmallerThanValue(cursor.sortKey) |
            (t.businessDate.equals(cursor.sortKey) &
                t.id.isSmallerThanValue(cursor.tieBreakerId)),
      );
    }

    final rows = await query.get();
    final hasMore = rows.length > limit;
    final pageItems = hasMore ? rows.sublist(0, limit) : rows;
    final last = pageItems.isEmpty ? null : pageItems.last;
    final nextCursor = hasMore && last != null
        ? KeysetCursor(sortKey: last.businessDate, tieBreakerId: last.id)
        : null;

    return KeysetPage(
      items: pageItems,
      nextCursor: nextCursor,
      hasMore: hasMore,
    );
  }
}
