import 'dart:io';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite;
import 'package:tagerly/core/errors/app_error.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';
import 'package:tagerly/data/repositories/backend_write_contracts.dart';

void main() {
  late AppDatabase db;
  late BackendReadRepository repository;

  setUp(() {
    db = AppDatabase.inMemory();
    repository = BackendReadRepository(db);
  });

  tearDown(() => db.close());

  test(
    'one operation receipt permits repeated products across multiple lines',
    () async {
      final productId = await repository.createProduct(
        code: 'SKU-MULTI',
        name: 'Multi line',
        baseUnitCode: 'piece',
      );
      await repository.addProductUnit(
        productId: productId,
        unitCode: 'carton',
        conversionNumerator: 12,
        conversionDenominator: 1,
      );
      await expectLater(
        () => db
            .into(db.productUnits)
            .insert(
              ProductUnitsCompanion.insert(
                productId: productId,
                unitCode: 'second-base',
                conversionNumerator: 1,
                conversionDenominator: 1,
                isBase: const Value(true),
              ),
            ),
        throwsA(isA<Exception>()),
      );

      final lines = [
        PostedPurchasePriceLine(
          productId: productId,
          sourceLineId: 'line-1',
          unitCode: 'carton',
          currencyCode: 'EGP',
          actualUnitPriceMinor: 1200,
          lineNetAmountMinor: 1200,
          receivedQuantityMilli: 1000,
          businessDate: 20261207,
          effectiveAtEpoch: 100,
          postingSequence: 1,
          postedAtEpoch: 101,
        ),
        PostedPurchasePriceLine(
          productId: productId,
          sourceLineId: 'line-2',
          unitCode: 'piece',
          currencyCode: 'EGP',
          actualUnitPriceMinor: 110,
          lineNetAmountMinor: 110,
          receivedQuantityMilli: 1000,
          businessDate: 20261207,
          effectiveAtEpoch: 100,
          postingSequence: 2,
          postedAtEpoch: 101,
        ),
      ];
      final first = await repository.recordPostedPurchasePriceBatch(
        operationId: 'purchase-op-1',
        payloadHash: 'payload-1',
        lines: lines,
      );
      expect(first.eventIds, hasLength(2));
      expect(await db.select(db.purchasePriceEvents).get(), hasLength(2));
      expect(await db.select(db.operationReceipts).get(), hasLength(1));

      final retry = await repository.recordPostedPurchasePriceBatch(
        operationId: 'purchase-op-1',
        payloadHash: 'payload-1',
        lines: lines,
      );
      expect(retry.wasExisting, isTrue);
      expect(retry.eventIds, first.eventIds);
      expect(await db.select(db.purchasePriceEvents).get(), hasLength(2));

      await expectLater(
        () => repository.recordPostedPurchasePriceBatch(
          operationId: 'purchase-op-1',
          payloadHash: 'different-payload',
          lines: lines,
        ),
        throwsA(isA<IdempotencyConflictFailure>()),
      );
    },
  );

  test('stores exact unit conversion and excludes gift-only line from latest price', () async {
    final productId = await repository.createProduct(
      code: 'SKU-PRICE',
      name: 'Price product',
      baseUnitCode: 'piece',
    );
    await repository.addProductUnit(
      productId: productId,
      unitCode: 'carton',
      conversionNumerator: 12,
      conversionDenominator: 1,
    );
    await repository.recordPostedPurchasePriceBatch(
      operationId: 'commercial-op',
      payloadHash: 'commercial',
      lines: [
        PostedPurchasePriceLine(
          productId: productId,
          sourceLineId: 'commercial-line',
          unitCode: 'carton',
          currencyCode: 'EGP',
          actualUnitPriceMinor: 1200,
          lineNetAmountMinor: 1200,
          receivedQuantityMilli: 1000,
          businessDate: 20261201,
          effectiveAtEpoch: 10,
          postingSequence: 1,
          postedAtEpoch: 10,
        ),
      ],
    );
    var snapshot = (await repository.fetchProductPriceSnapshot(productId))!;
    expect(snapshot.purchasePriceMinor, 1200);
    expect(snapshot.purchasePriceUnitCode, 'carton');
    final price = await db.select(db.latestProductPurchasePrices).getSingle();
    expect(price.conversionNumerator, 12);
    expect(price.conversionDenominator, 1);
    expect(price.baseUnitPriceNumeratorMinor, 1200);
    expect(price.baseUnitPriceDenominator, 12);

    await repository.recordPostedPurchasePriceBatch(
      operationId: 'gift-op',
      payloadHash: 'gift',
      lines: [
        PostedPurchasePriceLine(
          productId: productId,
          sourceLineId: 'gift-line',
          unitCode: 'piece',
          currencyCode: 'EGP',
          actualUnitPriceMinor: 0,
          lineNetAmountMinor: 0,
          receivedQuantityMilli: 1000,
          businessDate: 20261207,
          effectiveAtEpoch: 20,
          postingSequence: 1,
          postedAtEpoch: 20,
          isCommercial: false,
        ),
      ],
    );
    snapshot = (await repository.fetchProductPriceSnapshot(productId))!;
    expect(snapshot.purchasePriceMinor, 1200);
    expect(snapshot.purchasePriceUnitCode, 'carton');

    await db.delete(db.latestProductPurchasePrices).go();
    await repository.rebuildLatestPurchasePriceProjectionForProducts([
      productId,
    ]);
    expect(
      (await repository.fetchProductPriceSnapshot(productId))!
          .purchasePriceMinor,
      1200,
    );

    await repository.reversePostedPurchasePrice('commercial-line', 30);
    expect(
      (await repository.fetchProductPriceSnapshot(productId))!
          .purchasePriceMinor,
      isNull,
    );
    expect(await db.select(db.purchasePriceReversals).get(), hasLength(1));
  });

  test('failed multi-line write leaves no receipt or price facts', () async {
    final productId = await repository.createProduct(
      code: 'SKU-ROLLBACK',
      name: 'Rollback product',
      baseUnitCode: 'piece',
    );
    await expectLater(
      () => repository.recordPostedPurchasePriceBatch(
        operationId: 'rollback-op',
        payloadHash: 'rollback',
        lines: [
          PostedPurchasePriceLine(
            productId: productId,
            sourceLineId: 'valid-line',
            unitCode: 'piece',
            currencyCode: 'EGP',
            actualUnitPriceMinor: 10,
            lineNetAmountMinor: 10,
            receivedQuantityMilli: 1000,
            businessDate: 20261207,
            effectiveAtEpoch: 1,
            postingSequence: 1,
            postedAtEpoch: 1,
          ),
          PostedPurchasePriceLine(
            productId: 999,
            sourceLineId: 'invalid-line',
            unitCode: 'piece',
            currencyCode: 'EGP',
            actualUnitPriceMinor: 10,
            lineNetAmountMinor: 10,
            receivedQuantityMilli: 1000,
            businessDate: 20261207,
            effectiveAtEpoch: 1,
            postingSequence: 2,
            postedAtEpoch: 1,
          ),
        ],
      ),
      throwsA(isA<ValidationFailure>()),
    );
    expect(await db.select(db.operationReceipts).get(), isEmpty);
    expect(await db.select(db.purchasePriceEvents).get(), isEmpty);
  });

  test('catalog and history pages are bounded and stable', () async {
    for (var i = 0; i < 5; i++) {
      await repository.createProduct(
        code: 'CODE-$i',
        name: 'منتج $i',
        baseUnitCode: 'piece',
      );
    }
    final first = await repository.searchProductsPage(limit: 2);
    final second = await repository.searchProductsPage(
      cursor: first.nextCursor,
      limit: 2,
    );
    expect(first.items, hasLength(2));
    expect(second.items, hasLength(2));
    expect(
      first.items.map((item) => item.productId).toSet(),
      isNot(anyOf(contains(second.items.first.productId))),
    );
    expect(first.hasMore, isTrue);

    final plan = await db
        .customSelect(
          'EXPLAIN QUERY PLAN SELECT id FROM document_summaries '
          'WHERE (effective_at_epoch, posting_sequence, id) < (?, ?, ?) '
          'ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC LIMIT 20',
          variables: [
            Variable.withInt(100),
            Variable.withInt(1),
            Variable.withInt(1),
          ],
        )
        .get();
    final text = plan.map((row) => row.data.values.join(' ')).join('\n');
    expect(text, contains('idx_document_history_order'));
  });

  test('v1 relational database migrates without losing price history', () async {
    final directory = await Directory.systemTemp.createTemp(
      'tagerly_migration_',
    );
    final file = File(p.join(directory.path, 'v1.db'));
    final raw = sqlite.sqlite3.open(file.path);
    const migrationKey = 'phase-3-2-migration-key';
    raw.execute("PRAGMA key = '$migrationKey';");
    raw.execute('''
      CREATE TABLE catalog_products (
        id INTEGER PRIMARY KEY AUTOINCREMENT, code TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL, normalized_name TEXT NOT NULL,
        base_unit_code TEXT NOT NULL, default_purchase_price_minor INTEGER,
        active INTEGER NOT NULL DEFAULT 1, created_at_epoch INTEGER NOT NULL
      );
      CREATE TABLE product_units (
        product_id INTEGER NOT NULL, unit_code TEXT NOT NULL,
        conversion_numerator INTEGER NOT NULL, conversion_denominator INTEGER NOT NULL,
        is_base INTEGER NOT NULL DEFAULT 0, active INTEGER NOT NULL DEFAULT 1,
        PRIMARY KEY (product_id, unit_code)
      );
      CREATE TABLE catalog_parties (
        id INTEGER PRIMARY KEY AUTOINCREMENT, code TEXT NOT NULL UNIQUE,
        name TEXT NOT NULL, normalized_name TEXT NOT NULL, kind TEXT NOT NULL,
        phone TEXT, address TEXT, active INTEGER NOT NULL DEFAULT 1,
        created_at_epoch INTEGER NOT NULL
      );
      CREATE TABLE latest_product_purchase_prices (
        product_id INTEGER NOT NULL PRIMARY KEY, source_event_id INTEGER NOT NULL UNIQUE,
        source_line_id TEXT NOT NULL, unit_code TEXT NOT NULL, currency_code TEXT NOT NULL,
        actual_unit_price_minor INTEGER NOT NULL, line_net_amount_minor INTEGER NOT NULL,
        received_quantity_milli INTEGER NOT NULL, business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL, posting_sequence INTEGER NOT NULL
      );
      CREATE TABLE purchase_price_events (
        id INTEGER PRIMARY KEY AUTOINCREMENT, product_id INTEGER NOT NULL,
        source_operation_id TEXT NOT NULL UNIQUE, source_line_id TEXT NOT NULL UNIQUE,
        unit_code TEXT NOT NULL, currency_code TEXT NOT NULL,
        actual_unit_price_minor INTEGER NOT NULL, line_net_amount_minor INTEGER NOT NULL,
        received_quantity_milli INTEGER NOT NULL, business_date INTEGER NOT NULL,
        effective_at_epoch INTEGER NOT NULL, posting_sequence INTEGER NOT NULL,
        posted_at_epoch INTEGER NOT NULL, reversed_at_epoch INTEGER
      );
      INSERT INTO catalog_products (code, name, normalized_name, base_unit_code, created_at_epoch)
        VALUES ('MIG-1', 'Migrated', 'migrated', 'piece', 1);
      INSERT INTO product_units (product_id, unit_code, conversion_numerator, conversion_denominator, is_base)
        VALUES (1, 'piece', 1, 1, 1);
      INSERT INTO purchase_price_events
        (product_id, source_operation_id, source_line_id, unit_code, currency_code,
         actual_unit_price_minor, line_net_amount_minor, received_quantity_milli,
         business_date, effective_at_epoch, posting_sequence, posted_at_epoch)
        VALUES (1, 'mig-op', 'mig-line', 'piece', 'EGP', 77, 77, 1000, 20261201, 1, 1, 2);
      INSERT INTO latest_product_purchase_prices
        (product_id, source_event_id, source_line_id, unit_code, currency_code,
         actual_unit_price_minor, line_net_amount_minor, received_quantity_milli,
         business_date, effective_at_epoch, posting_sequence)
        VALUES (1, 1, 'mig-line', 'piece', 'EGP', 77, 77, 1000, 20261201, 1, 1);
      PRAGMA user_version = 1;
    ''');
    raw.close();

    await db.close();
    final migrated = AppDatabase.encryptedFile(
      file: file,
      passphrase: migrationKey,
      runInBackground: false,
    );
    final health = await migrated.inspectHealth();
    expect(health.isReady, isTrue, reason: health.errorDetail);
    expect(health.schemaVersion, 9);
    final reconciliationTables = await migrated
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' AND name IN "
          "('stock_reconciliation_lines', 'cash_reconciliations', 'opening_balance_records', "
          "'opening_cash_entries', 'opening_party_entries', 'opening_stock_lines', "
          "'correction_records', 'financial_report_adjustments') ORDER BY name",
        )
        .get();
    expect(
      reconciliationTables.map((row) => row.read<String>('name')).toList(),
      [
        'cash_reconciliations',
        'correction_records',
        'financial_report_adjustments',
        'opening_balance_records',
        'opening_cash_entries',
        'opening_party_entries',
        'opening_stock_lines',
        'stock_reconciliation_lines',
      ],
    );
    final migratedColumns = await migrated
        .customSelect('PRAGMA table_info(stock_reconciliation_lines)')
        .get();
    expect(
      migratedColumns.map((row) => row.read<String>('name')),
      containsAll([
        'valuation_source',
        'valuation_source_event_id',
        'valuation_cost_minor',
        'adjustment_document_id',
        'adjustment_movement_id',
        'adjustment_journal_entry_id',
      ]),
    );
    final movementColumns = await migrated
        .customSelect('PRAGMA table_info(inventory_movements)')
        .get();
    expect(
      movementColumns.map((row) => row.read<String>('name')),
      containsAll([
        'stock_reconciliation_line_id',
        'opening_stock_line_id',
        'correction_document_id',
      ]),
    );
    expect(
      (await BackendReadRepository(migrated).fetchProductPriceSnapshot(1))!
          .purchasePriceMinor,
      77,
    );
    await migrated.close();
    await directory.delete(recursive: true);
  });
  test(
    'encrypted relational database rejects plaintext and wrong-key opens',
    () async {
      await db.close();
      final directory = await Directory.systemTemp.createTemp(
        'tagerly_encrypted_',
      );
      final file = File(p.join(directory.path, 'encrypted.db'));
      final encrypted = AppDatabase.encryptedFile(
        file: file,
        passphrase: 'phase-3-2-test-key',
        runInBackground: false,
      );
      final health = await encrypted.inspectHealth();
      expect(health.isReady, isTrue, reason: health.errorDetail);
      expect(health.isEncrypted, isTrue);
      expect(health.cipherVersion, isNot('none'));
      expect(health.journalMode.toLowerCase(), 'wal');
      expect(health.synchronousMode, 2);
      expect(health.foreignKeysEnabled, isTrue);
      await encrypted.close();

      final bytes = await file.readAsBytes();
      expect(String.fromCharCodes(bytes.take(15)), isNot('SQLite format 3'));
      final plaintext = sqlite.sqlite3.open(file.path);
      expect(
        () => plaintext.select('SELECT count(*) FROM sqlite_master'),
        throwsA(isA<Exception>()),
      );
      plaintext.close();

      final wrongKey = AppDatabase.encryptedFile(
        file: file,
        passphrase: 'wrong-key',
        runInBackground: false,
      );
      final wrongHealth = await wrongKey.inspectHealth();
      expect(wrongHealth.isReady, isFalse);
      await wrongKey.close();
      await directory.delete(recursive: true);
    },
  );
}
