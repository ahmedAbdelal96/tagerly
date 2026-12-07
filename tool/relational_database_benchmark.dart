import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:sqlite3/sqlite3.dart' as sqlite;

/// Measures the Phase 3.1 relational schema shape outside the production app.
///
/// This deliberately uses the same table and index names as the backend
/// foundation, but creates a disposable database and never imports Flutter
/// application code. It is host-side evidence only; it is not Android or UI
/// performance evidence and does not measure an approved posting workflow.
void main(List<String> args) {
  final sizes = _parseSizes(args);
  final root = Directory.systemTemp.createTempSync('tagerly_relational_');
  final results = <Map<String, Object?>>[];
  try {
    for (final size in sizes) {
      results.add(_runDataset(root, size));
    }
    stdout.writeln(
      const JsonEncoder.withIndent('  ').convert({
        'tool': 'tool/relational_database_benchmark.dart',
        'datasets': results,
        'uiResponsiveness': 'Not measurable in this CLI benchmark; use a release/profile APK with frame timing.',
        'androidPerformance': 'Not measured. Windows host results are not Android acceptance evidence.',
      }),
    );
  } finally {
    try {
      root.deleteSync(recursive: true);
    } on FileSystemException {
      // Windows may retain a transient WAL/SHM handle after sqlite3.close.
      // Benchmark output is already emitted; an orphaned temp fixture is safe
      // and preferable to hiding measured results.
    }
  }
}

List<int> _parseSizes(List<String> args) {
  final argument = args
      .where((value) => value.startsWith('--rows='))
      .firstOrNull;
  if (argument == null) return const [10000, 100000];
  return argument
      .substring('--rows='.length)
      .split(',')
      .map(int.parse)
      .where((value) => value > 0)
      .toList(growable: false);
}

Map<String, Object?> _runDataset(Directory root, int documentCount) {
  final dbFile = File('${root.path}/relational_$documentCount.db');
  final walFile = File('${dbFile.path}-wal');
  final db = sqlite.sqlite3.open(dbFile.path);
  final productCount = math.min(
    100000,
    math.max(1000, (documentCount / 10).ceil()),
  );
  final partyCount = math.min(
    10000,
    math.max(100, (documentCount / 100).ceil()),
  );
  const linesPerDocument = 5;

  try {
    _configure(db);
    _createSchema(db);
    final insertWatch = Stopwatch()..start();
    db.execute('BEGIN IMMEDIATE;');
    final productInsert = db.prepare(
      'INSERT INTO catalog_products '
      '(code, name, normalized_name, normalized_code, base_unit_code, created_at_epoch) '
      'VALUES (?, ?, ?, ?, ?, ?);',
    );
    for (var i = 1; i <= productCount; i++) {
      final code = 'SKU-${i.toString().padLeft(6, '0')}';
      productInsert.execute([
        code,
        'Product $i',
        'product $i',
        code.toLowerCase(),
        'piece',
        i,
      ]);
    }
    productInsert.close();

    final partyInsert = db.prepare(
      'INSERT INTO catalog_parties '
      '(code, name, normalized_name, normalized_code, kind, created_at_epoch) '
      'VALUES (?, ?, ?, ?, ?, ?);',
    );
    for (var i = 1; i <= partyCount; i++) {
      partyInsert.execute([
        'PARTY-${i.toString().padLeft(5, '0')}',
        'Party $i',
        'party $i',
        'party-${i.toString().padLeft(5, '0')}',
        i.isEven ? 'supplier' : 'customer',
        i,
      ]);
    }
    partyInsert.close();

    final documentInsert = db.prepare(
      'INSERT INTO document_summaries '
      '(external_id, document_type, business_date, effective_at_epoch, '
      'posting_sequence, party_id, total_minor, status) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, ?);',
    );
    final lineInsert = db.prepare(
      'INSERT INTO document_lines '
      '(document_id, line_no, product_id, quantity_milli, unit_price_minor) '
      'VALUES (?, ?, ?, ?, ?);',
    );
    final purchaseInsert = db.prepare(
      'INSERT INTO purchase_price_events '
      '(product_id, source_operation_id, source_line_id, unit_code, '
      'currency_code, conversion_numerator, conversion_denominator, '
      'base_unit_price_numerator_minor, base_unit_price_denominator, '
      'is_commercial, actual_unit_price_minor, line_net_amount_minor, '
      'received_quantity_milli, business_date, effective_at_epoch, '
      'posting_sequence, posted_at_epoch) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);',
    );
    for (var document = 1; document <= documentCount; document++) {
      final partyId = 1 + (document % partyCount);
      final businessDate = 20200101 + (document % 5475);
      final effectiveAt = document;
      documentInsert.execute([
        'DOC-$document',
        'purchase',
        businessDate,
        effectiveAt,
        document,
        partyId,
        500000 + document,
        'posted',
      ]);
      db.execute(
        'INSERT INTO operation_receipts '
        '(operation_id, payload_hash, result_code, result_count, status, created_at_epoch, committed_at_epoch) '
        "VALUES ('OP-$document', 'benchmark-$document', 'posted_purchase_price_batch', 5, 'committed', ?, ?);",
        [effectiveAt, effectiveAt],
      );
      final documentId = db.lastInsertRowId;
      for (var line = 1; line <= linesPerDocument; line++) {
        final productId =
            1 + ((document * linesPerDocument + line) % productCount);
        final price = 10000 + ((document + line) % 500000);
        lineInsert.execute([documentId, line, productId, 1000, price]);
        purchaseInsert.execute([
          productId,
          'OP-$document',
          'OP-$document-LINE-$line',
          'piece',
          'EGP',
          1,
          1,
          price,
          1,
          1,
          price,
          price,
          1000,
          businessDate,
          effectiveAt,
          document * linesPerDocument + line,
          effectiveAt,
        ]);
      }
    }
    documentInsert.close();
    lineInsert.close();
    purchaseInsert.close();

    db.execute('''
      INSERT INTO latest_product_purchase_prices
        (product_id, source_event_id, source_line_id, unit_code, currency_code,
         conversion_numerator, conversion_denominator,
         base_unit_price_numerator_minor, base_unit_price_denominator,
         is_commercial, actual_unit_price_minor, line_net_amount_minor,
         received_quantity_milli,
         business_date, effective_at_epoch, posting_sequence)
      SELECT product_id, id, source_line_id, unit_code, currency_code,
             conversion_numerator, conversion_denominator,
             base_unit_price_numerator_minor, base_unit_price_denominator,
             is_commercial, actual_unit_price_minor, line_net_amount_minor,
             received_quantity_milli,
             business_date, effective_at_epoch, posting_sequence
      FROM (
        SELECT e.*, ROW_NUMBER() OVER (
          PARTITION BY product_id
          ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC
        ) AS row_number
        FROM purchase_price_events e
      )
      WHERE row_number = 1;
    ''');

    final stockInsert = db.prepare(
      'INSERT INTO stock_balances '
      '(product_id, location_id, quantity_milli, carrying_cost_minor, source_sequence) '
      'VALUES (?, 1, ?, ?, ?);',
    );
    for (var product = 1; product <= productCount; product++) {
      stockInsert.execute([product, 100000, 50000000 + product, documentCount]);
    }
    stockInsert.close();
    final balanceInsert = db.prepare(
      'INSERT INTO party_balances '
      '(party_id, receivable_minor, payable_minor, credit_minor, source_sequence) '
      'VALUES (?, ?, ?, ?, ?);',
    );
    for (var party = 1; party <= partyCount; party++) {
      balanceInsert.execute([party, party * 100, party * 50, 0, documentCount]);
    }
    balanceInsert.close();
    db.execute('COMMIT;');
    insertWatch.stop();

    final querySpecifications = <String, _QuerySpec>{
      'productPickerCurrentPrice': _QuerySpec(
        'SELECT p.id, p.code, l.actual_unit_price_minor '
        'FROM catalog_products p '
        'LEFT JOIN latest_product_purchase_prices l ON l.product_id = p.id '
        'WHERE p.id = ? LIMIT 1;',
        [productCount ~/ 2],
      ),
      'productPrefixSearch': _QuerySpec(
        'SELECT id, code FROM catalog_products '
        'WHERE active = 1 AND normalized_name >= ? AND normalized_name < ? '
        'ORDER BY normalized_name ASC, id ASC LIMIT 20;',
        ['product 00', 'product 00\uFFFF'],
      ),
      'documentHistoryFirstPage': _QuerySpec(
        'SELECT id, external_id FROM document_summaries '
        'ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC LIMIT 20;',
        const [],
      ),
      'documentHistoryDeepPage': _QuerySpec(
        'SELECT id, external_id FROM document_summaries '
        'WHERE (effective_at_epoch, posting_sequence, id) < (?, ?, ?) '
        'ORDER BY effective_at_epoch DESC, posting_sequence DESC, id DESC LIMIT 20;',
        [documentCount ~/ 2, documentCount ~/ 2, documentCount ~/ 2],
      ),
      'partyHistory': _QuerySpec(
        'SELECT id, total_minor FROM document_summaries '
        'WHERE party_id = ? ORDER BY effective_at_epoch DESC, '
        'posting_sequence DESC, id DESC LIMIT 20;',
        [1 + (partyCount ~/ 2)],
      ),
      'productMovementHistory': _QuerySpec(
        'SELECT id, actual_unit_price_minor FROM purchase_price_events '
        'WHERE product_id = ? ORDER BY effective_at_epoch DESC, '
        'posting_sequence DESC, id DESC LIMIT 20;',
        [1 + (productCount ~/ 2)],
      ),
      'currentStockBalance': _QuerySpec(
        'SELECT quantity_milli, carrying_cost_minor FROM stock_balances '
        'WHERE product_id = ? AND location_id = 1;',
        [1 + (productCount ~/ 2)],
      ),
      'partyBalance': _QuerySpec(
        'SELECT receivable_minor, payable_minor FROM party_balances '
        'WHERE party_id = ?;',
        [1 + (partyCount ~/ 2)],
      ),
      'monthlySummary': _QuerySpec(
        'SELECT SUM(total_minor) FROM document_summaries '
        'WHERE status = ? AND business_date BETWEEN ? AND ?;',
        const ['posted', 20230101, 20231231],
      ),
    };
    final plans = <String, List<String>>{};
    final timings = <String, Map<String, double>>{};
    for (final entry in querySpecifications.entries) {
      final spec = entry.value;
      final plan = db.select('EXPLAIN QUERY PLAN ${spec.sql}', spec.arguments);
      plans[entry.key] = plan.map((row) => row.values.join(' ')).toList();
      timings[entry.key] = _measure(30, () {
        db.select(spec.sql, spec.arguments);
      });
    }

    final databaseBytesBeforeCheckpoint = dbFile.lengthSync();
    final walBytesBeforeCheckpoint = walFile.existsSync()
        ? walFile.lengthSync()
        : 0;
    db.execute('PRAGMA wal_checkpoint(TRUNCATE);');
    return {
      'documents': documentCount,
      'documentLines': documentCount * linesPerDocument,
      'purchasePriceEvents': documentCount * linesPerDocument,
      'products': productCount,
      'parties': partyCount,
      'stockBalances': productCount,
      'partyBalances': partyCount,
      'insertAndProjectionMs': insertWatch.elapsedMicroseconds / 1000,
      'queryTimingsMs': timings,
      'queryPlans': plans,
      'databaseBytesBeforeCheckpoint': databaseBytesBeforeCheckpoint,
      'walBytesBeforeCheckpoint': walBytesBeforeCheckpoint,
      'databaseBytesAfterCheckpoint': dbFile.lengthSync(),
      'rssBytes': ProcessInfo.currentRss,
      'conditions': {
        'host': Platform.operatingSystem,
        'journalMode': 'WAL',
        'synchronous': 'FULL',
        'foreignKeys': true,
        'warmIterations': 30,
        'linesPerDocument': linesPerDocument,
        'encrypted': _cipherVersion(db),
      },
    };
  } finally {
    db.close();
  }
}

void _configure(sqlite.Database db) {
  db.execute("PRAGMA key = 'tagerly-phase3-relational-benchmark-only-key';");
  db.execute('PRAGMA foreign_keys = ON;');
  db.execute('PRAGMA journal_mode = WAL;');
  db.execute('PRAGMA synchronous = FULL;');
}

void _createSchema(sqlite.Database db) {
  db.execute('''
    CREATE TABLE catalog_products (
      id INTEGER PRIMARY KEY,
      code TEXT NOT NULL UNIQUE,
      name TEXT NOT NULL,
      normalized_name TEXT NOT NULL,
      normalized_code TEXT NOT NULL,
      base_unit_code TEXT NOT NULL,
      active INTEGER NOT NULL DEFAULT 1,
      created_at_epoch INTEGER NOT NULL
    );
  ''');
  db.execute(
    'CREATE INDEX idx_catalog_products_search ON catalog_products(normalized_name, id);',
  );
  db.execute(
    'CREATE INDEX idx_catalog_products_code_search ON catalog_products(normalized_code, id);',
  );
  db.execute('''
    CREATE TABLE catalog_parties (
      id INTEGER PRIMARY KEY,
      code TEXT NOT NULL UNIQUE,
      name TEXT NOT NULL,
      normalized_name TEXT NOT NULL,
      normalized_code TEXT NOT NULL,
      kind TEXT NOT NULL,
      active INTEGER NOT NULL DEFAULT 1,
      created_at_epoch INTEGER NOT NULL
    );
  ''');
  db.execute(
    'CREATE INDEX idx_catalog_parties_search ON catalog_parties(normalized_name, id);',
  );
  db.execute(
    'CREATE INDEX idx_catalog_parties_code_search ON catalog_parties(normalized_code, id);',
  );
  db.execute('''
    CREATE TABLE document_summaries (
      id INTEGER PRIMARY KEY,
      external_id TEXT NOT NULL UNIQUE,
      document_type TEXT NOT NULL,
      business_date INTEGER NOT NULL,
      effective_at_epoch INTEGER NOT NULL,
      posting_sequence INTEGER NOT NULL,
      party_id INTEGER REFERENCES catalog_parties(id),
      total_minor INTEGER NOT NULL,
      status TEXT NOT NULL
    );
  ''');
  db.execute(
    'CREATE INDEX idx_document_history_order ON document_summaries(effective_at_epoch DESC, posting_sequence DESC, id DESC);',
  );
  db.execute(
    'CREATE INDEX idx_document_party_history ON document_summaries(party_id, effective_at_epoch DESC, posting_sequence DESC, id DESC);',
  );
  db.execute(
    'CREATE INDEX idx_document_summary_date_status ON document_summaries(status, business_date);',
  );
  db.execute('''
    CREATE TABLE document_lines (
      id INTEGER PRIMARY KEY,
      document_id INTEGER NOT NULL REFERENCES document_summaries(id),
      line_no INTEGER NOT NULL,
      product_id INTEGER NOT NULL REFERENCES catalog_products(id),
      quantity_milli INTEGER NOT NULL,
      unit_price_minor INTEGER NOT NULL,
      UNIQUE(document_id, line_no)
    );
  ''');
  db.execute(
    'CREATE INDEX idx_document_lines_product ON document_lines(product_id, id);',
  );
  db.execute('''
    CREATE TABLE operation_receipts (
      operation_id TEXT PRIMARY KEY,
      payload_hash TEXT NOT NULL,
      result_code TEXT NOT NULL,
      result_count INTEGER NOT NULL,
      status TEXT NOT NULL,
      created_at_epoch INTEGER NOT NULL,
      committed_at_epoch INTEGER
    );
  ''');
  db.execute('''
    CREATE TABLE purchase_price_events (
      id INTEGER PRIMARY KEY,
      product_id INTEGER NOT NULL REFERENCES catalog_products(id),
      source_operation_id TEXT NOT NULL REFERENCES operation_receipts(operation_id),
      source_line_id TEXT NOT NULL UNIQUE,
      unit_code TEXT NOT NULL,
      currency_code TEXT NOT NULL,
      conversion_numerator INTEGER NOT NULL,
      conversion_denominator INTEGER NOT NULL,
      base_unit_price_numerator_minor INTEGER NOT NULL,
      base_unit_price_denominator INTEGER NOT NULL,
      is_commercial INTEGER NOT NULL DEFAULT 1,
      actual_unit_price_minor INTEGER NOT NULL,
      line_net_amount_minor INTEGER NOT NULL,
      received_quantity_milli INTEGER NOT NULL,
      business_date INTEGER NOT NULL,
      effective_at_epoch INTEGER NOT NULL,
      posting_sequence INTEGER NOT NULL,
      posted_at_epoch INTEGER NOT NULL,
      reversed_at_epoch INTEGER
    );
  ''');
  db.execute(
    'CREATE INDEX idx_purchase_price_product_order ON purchase_price_events(product_id, effective_at_epoch DESC, posting_sequence DESC, id DESC);',
  );
  db.execute('''
    CREATE TABLE latest_product_purchase_prices (
      product_id INTEGER PRIMARY KEY REFERENCES catalog_products(id),
      source_event_id INTEGER NOT NULL UNIQUE REFERENCES purchase_price_events(id),
      source_line_id TEXT NOT NULL,
      unit_code TEXT NOT NULL,
      currency_code TEXT NOT NULL,
      conversion_numerator INTEGER NOT NULL,
      conversion_denominator INTEGER NOT NULL,
      base_unit_price_numerator_minor INTEGER NOT NULL,
      base_unit_price_denominator INTEGER NOT NULL,
      is_commercial INTEGER NOT NULL DEFAULT 1,
      actual_unit_price_minor INTEGER NOT NULL,
      line_net_amount_minor INTEGER NOT NULL,
      received_quantity_milli INTEGER NOT NULL,
      business_date INTEGER NOT NULL,
      effective_at_epoch INTEGER NOT NULL,
      posting_sequence INTEGER NOT NULL
    );
  ''');
  db.execute('''
    CREATE TABLE stock_balances (
      product_id INTEGER NOT NULL REFERENCES catalog_products(id),
      location_id INTEGER NOT NULL,
      quantity_milli INTEGER NOT NULL,
      carrying_cost_minor INTEGER NOT NULL,
      source_sequence INTEGER NOT NULL,
      PRIMARY KEY(product_id, location_id)
    );
  ''');
  db.execute('''
    CREATE TABLE party_balances (
      party_id INTEGER PRIMARY KEY REFERENCES catalog_parties(id),
      receivable_minor INTEGER NOT NULL DEFAULT 0,
      payable_minor INTEGER NOT NULL DEFAULT 0,
      credit_minor INTEGER NOT NULL DEFAULT 0,
      source_sequence INTEGER NOT NULL
    );
  ''');
}

Map<String, double> _measure(int iterations, void Function() operation) {
  var firstMicros = 0;
  for (var i = 0; i < 5; i++) {
    final watch = Stopwatch()..start();
    operation();
    watch.stop();
    if (i == 0) firstMicros = watch.elapsedMicroseconds;
  }
  final samples = <int>[];
  for (var i = 0; i < iterations; i++) {
    final watch = Stopwatch()..start();
    operation();
    watch.stop();
    samples.add(watch.elapsedMicroseconds);
  }
  samples.sort();
  final p95Index = math.min(
    samples.length - 1,
    (samples.length * .95).ceil() - 1,
  );
  return {
    'coldFirstMs': firstMicros / 1000,
    'medianMs': samples[samples.length ~/ 2] / 1000,
    'p95Ms': samples[p95Index] / 1000,
    'maxMs': samples.last / 1000,
  };
}

String _cipherVersion(sqlite.Database db) {
  try {
    final rows = db.select('PRAGMA cipher_version;');
    return rows.isEmpty ? 'unavailable' : rows.first.values.first.toString();
  } catch (_) {
    return 'unavailable';
  }
}

final class _QuerySpec {
  const _QuerySpec(this.sql, this.arguments);

  final String sql;
  final List<Object?> arguments;
}
