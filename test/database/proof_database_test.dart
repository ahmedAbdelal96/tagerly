import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/data/database/proof_database.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('tagerly_db_proof_');
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('encrypted NativeDatabase in background enforces WAL, FULL sync, FK, and cipher', () async {
    final dbFile = File(p.join(tempDir.path, 'encrypted_proof.db'));
    final db = ProofDatabase.encryptedFile(
      file: dbFile,
      passphrase: 'test-passphrase-123',
      runInBackground: true,
    );

    final health = await db.inspectHealth();
    expect(health.isReady, isTrue, reason: health.errorDetail);
    expect(health.isEncrypted, isTrue);
    expect(health.cipherVersion, isNot('none'));
    expect(health.cipherVersion, isNotEmpty);
    expect(health.schemaVersion, 2);
    expect(health.journalMode.toLowerCase(), 'wal');
    expect(health.synchronousMode, 2); // FULL = 2
    expect(health.foreignKeysEnabled, isTrue);

    await db.close();

    // The encrypted file must not expose a normal SQLite header or open as a
    // readable plaintext database without the key.
    final bytes = await dbFile.readAsBytes();
    expect(String.fromCharCodes(bytes.take(15)), isNot('SQLite format 3'));
    final plaintextDb = sqlite.sqlite3.open(dbFile.path);
    addTearDown(plaintextDb.close);
    expect(
      () => plaintextDb.select('SELECT count(*) FROM sqlite_master;'),
      throwsA(isA<Exception>()),
    );

    // Re-opening with wrong passphrase must fail rather than fall back.
    final wrongKeyDb = ProofDatabase.encryptedFile(
      file: dbFile,
      passphrase: 'wrong-passphrase',
      runInBackground: false,
    );
    final wrongHealth = await wrongKeyDb.inspectHealth();
    expect(wrongHealth.isReady, isFalse);
    await wrongKeyDb.close();
  });

  test('atomic rollback, idempotency, conflict detection, and mutable stock validation', () async {
    final db = ProofDatabase.inMemory();
    addTearDown(db.close);

    final itemId = await db
        .into(db.proofItems)
        .insert(
          ProofItemsCompanion.insert(
            code: 'SKU-01',
            stockMilli: const Value(5000),
          ),
        );

    // First application succeeds.
    final firstResult = await db.applySyntheticStockDelta(
      operationId: 'op-1',
      payloadHash: 'hash-a',
      itemId: itemId,
      deltaMilli: -2000,
      businessDate: 20261206,
    );
    expect(firstResult, 'APPLIED');

    // Duplicate retry with identical payloadHash is idempotent.
    final retryResult = await db.applySyntheticStockDelta(
      operationId: 'op-1',
      payloadHash: 'hash-a',
      itemId: itemId,
      deltaMilli: -2000,
      businessDate: 20261206,
    );
    expect(retryResult, 'APPLIED');

    final itemAfterRetry = await (db.select(
      db.proofItems,
    )..where((t) => t.id.equals(itemId))).getSingle();
    expect(itemAfterRetry.stockMilli, 3000);

    // Reusing operationId with a conflicting payloadHash must throw.
    await expectLater(
      () => db.applySyntheticStockDelta(
        operationId: 'op-1',
        payloadHash: 'hash-different',
        itemId: itemId,
        deltaMilli: -1000,
        businessDate: 20261206,
      ),
      throwsA(isA<IdempotencyConflictFailure>()),
    );

    // Insufficient stock rolls back cleanly with zero partial writes.
    await expectLater(
      () => db.applySyntheticStockDelta(
        operationId: 'op-2',
        payloadHash: 'hash-b',
        itemId: itemId,
        deltaMilli: -4000,
        businessDate: 20261206,
      ),
      throwsA(isA<ValidationFailure>()),
    );

    final op2 = await (db.select(
      db.proofOperations,
    )..where((t) => t.operationId.equals('op-2'))).getSingleOrNull();
    expect(op2, isNull);

    // Foreign key constraint rejects unknown itemId.
    await expectLater(
      () => db
          .into(db.proofLedgerEntries)
          .insert(
            ProofLedgerEntriesCompanion.insert(
              itemId: 9999,
              operationId: 'op-1',
              businessDate: 20261206,
              deltaMilli: 1000,
            ),
          ),
      throwsA(isA<Exception>()),
    );
  });

  test('indexed keyset pagination and v1 -> v2 schema migration', () async {
    final v1File = File(p.join(tempDir.path, 'migrate_v1.db'));
    // Create a genuine v1 encrypted database without proof_ledger_entries.
    final raw = sqlite.sqlite3.open(v1File.path);
    raw.execute("PRAGMA key = 'mig-key';");
    raw.execute('''
      CREATE TABLE proof_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        code TEXT NOT NULL UNIQUE,
        stock_milli INTEGER NOT NULL DEFAULT 0,
        balance_minor INTEGER NOT NULL DEFAULT 0
      );
    ''');
    raw.execute('''
      CREATE TABLE proof_operations (
        operation_id TEXT PRIMARY KEY NOT NULL,
        payload_hash TEXT NOT NULL,
        result_code TEXT NOT NULL,
        created_at_epoch INTEGER NOT NULL
      );
    ''');
    raw.execute(
      "INSERT INTO proof_items (code, stock_milli) VALUES ('SKU-MIG', 10000);",
    );
    raw.execute('PRAGMA user_version = 1;');
    raw.close();

    // Reopen via ProofDatabase (schemaVersion == 2) and verify migration.
    final db = ProofDatabase.encryptedFile(
      file: v1File,
      passphrase: 'mig-key',
      runInBackground: false,
    );
    addTearDown(db.close);

    final health = await db.inspectHealth();
    expect(health.isReady, isTrue);
    expect(health.schemaVersion, 2);

    final items = await db.select(db.proofItems).get();
    expect(items.length, 1);
    final itemId = items.first.id;

    // Insert 5 ledger entries and paginate with page size 2.
    for (var i = 1; i <= 5; i++) {
      await db.applySyntheticStockDelta(
        operationId: 'mig-op-$i',
        payloadHash: 'h-$i',
        itemId: itemId,
        deltaMilli: -1000,
        businessDate: 20261200 + i,
      );
    }

    final page1 = await db.fetchLedgerPage(limit: 2);
    expect(page1.items.length, 2);
    expect(page1.hasMore, isTrue);
    expect(page1.items.map((e) => e.businessDate), [20261205, 20261204]);

    final page2 = await db.fetchLedgerPage(cursor: page1.nextCursor, limit: 2);
    expect(page2.items.length, 2);
    expect(page2.hasMore, isTrue);
    expect(page2.items.map((e) => e.businessDate), [20261203, 20261202]);

    final page3 = await db.fetchLedgerPage(cursor: page2.nextCursor, limit: 2);
    expect(page3.items.length, 1);
    expect(page3.hasMore, isFalse);
    expect(page3.items.single.businessDate, 20261201);

    // Verify query plan uses the (business_date, id) index.
    final plan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT * FROM proof_ledger_entries '
          'ORDER BY business_date DESC, id DESC LIMIT 21;',
        )
        .get();
    final planText = plan.map((r) => r.data.values.join(' ')).join('\n');
    expect(planText, contains('idx_proof_ledger_date_id'));
  });
}
