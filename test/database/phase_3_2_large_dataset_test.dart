import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/data/database/app_database.dart';
import 'package:tagerly/data/repositories/backend_read_repository.dart';

void main() {
  test('keeps bounded history search over the Phase 3.2 fixture scale', () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final repository = BackendReadRepository(db);

    final customers = <int>[];
    for (var index = 0; index < 500; index++) {
      customers.add(
        await repository.createParty(
          code: 'C-${index.toString().padLeft(4, '0')}',
          name: 'عميل $index',
          kind: 'customer',
        ),
      );
    }
    for (var index = 0; index < 100; index++) {
      await repository.createParty(
        code: 'S-${index.toString().padLeft(4, '0')}',
        name: 'مورد $index',
        kind: 'supplier',
      );
    }
    final products = <int>[];
    for (var index = 0; index < 1000; index++) {
      products.add(
        await repository.createProduct(
          code: 'P-${index.toString().padLeft(4, '0')}',
          name: 'صنف $index',
          baseUnitCode: 'قطعة',
          defaultPurchasePriceMinor: 1000 + index,
        ),
      );
    }
    final locationId = await repository.createStockLocation(
      code: 'FIXTURE',
      name: 'مخزن الاختبار',
      isDefault: true,
    );
    for (var index = 0; index < 300; index++) {
      await db
          .into(db.stockBalances)
          .insert(
            StockBalancesCompanion.insert(
              productId: products[index],
              locationId: locationId,
              quantityMilli: 1000,
              carryingCostMinor: 100000,
              sourceSequence: index + 1,
            ),
          );
    }

    await db.customStatement('''
      WITH RECURSIVE seq(i) AS (
        SELECT 1
        UNION ALL
        SELECT i + 1 FROM seq WHERE i < 50000
      )
      INSERT INTO document_summaries
        (external_id, document_type, business_date, effective_at_epoch,
         posting_sequence, party_id, total_minor, status)
      SELECT
        'fixture-doc-' || i,
        'sale',
        20240101 + (i % 300),
        1700000000 + i,
        i,
        ${customers.first} + ((i - 1) % 500),
        10000 + i,
        'posted'
      FROM seq;
    ''');

    final page = await repository.fetchDocumentHistory(limit: 20);
    expect(page.items, hasLength(20));
    expect(page.hasMore, isTrue);

    final stopwatch = Stopwatch()..start();
    var cursor = await repository.fetchDocumentHistory(
      query: 'fixture-doc-499',
      limit: 20,
    );
    var matching = cursor.items.length;
    var pages = 1;
    while (cursor.nextCursor != null && pages < 20) {
      cursor = await repository.fetchDocumentHistory(
        query: 'fixture-doc-499',
        cursor: cursor.nextCursor,
        limit: 20,
      );
      matching += cursor.items.length;
      pages++;
    }
    stopwatch.stop();

    expect(matching, greaterThanOrEqualTo(100));
    expect(pages, greaterThan(1));
    expect(
      (await repository.fetchDocumentHistory(query: 'fixture-doc-49999'))
          .items
          .single
          .externalId,
      'fixture-doc-49999',
    );
    expect(
      (await db
              .customSelect('SELECT COUNT(*) AS count FROM document_summaries')
              .getSingle())
          .read<int>('count'),
      50000,
    );
    stdout.writeln(
      'Phase 3.2 fixture: 500 customers, 100 suppliers, 1000 products, '
      '300 stocked products, 50000 documents; paged search ${stopwatch.elapsedMilliseconds}ms',
    );
  });
}
