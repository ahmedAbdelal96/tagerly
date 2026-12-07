import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:sqlite3/sqlite3.dart' as sqlite;

/// Disposable encrypted SQLite benchmark for the Phase 1.1 foundation.
///
/// This utility is intentionally outside lib/ and is never bundled into the
/// production application. It measures database/query behavior only; it is
/// not a financial workflow benchmark.
void main() {
  const datasetSizes = <int>[10000, 100000, 1000000];
  final root = Directory.systemTemp.createTempSync('tagerly_benchmark_');
  final results = <Map<String, Object?>>[];

  try {
    for (final size in datasetSizes) {
      results.add(_runDataset(root, size));
    }

    stdout.writeln(
      const JsonEncoder.withIndent('  ').convert({
        'tool': 'tool/proof_database_benchmark.dart',
        'datasets': results,
        'uiResponsiveness': 'Not measurable in this CLI benchmark; run the same workload in a profile APK with frame timing.',
      }),
    );
  } finally {
    root.deleteSync(recursive: true);
  }
}

Map<String, Object?> _runDataset(Directory root, int rowCount) {
  final dbFile = File('${root.path}/proof_$rowCount.db');
  final walFile = File('${dbFile.path}-wal');
  final db = sqlite.sqlite3.open(dbFile.path);
  const passphrase = 'tagerly-phase1-benchmark-only-key';

  try {
    db.execute("PRAGMA key = '$passphrase';");
    db.execute('PRAGMA foreign_keys = ON;');
    db.execute('PRAGMA journal_mode = WAL;');
    db.execute('PRAGMA synchronous = FULL;');
    db.execute('PRAGMA user_version = 1;');
    db.execute('''
      CREATE TABLE benchmark_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        code TEXT NOT NULL,
        business_date INTEGER NOT NULL,
        category INTEGER NOT NULL,
        amount_minor INTEGER NOT NULL,
        quantity_milli INTEGER NOT NULL
      );
    ''');

    final insertWatch = Stopwatch()..start();
    db.execute('BEGIN IMMEDIATE;');
    final insert = db.prepare(
      'INSERT INTO benchmark_records '
      '(code, business_date, category, amount_minor, quantity_milli) '
      'VALUES (?, ?, ?, ?, ?);',
    );
    for (var i = 0; i < rowCount; i++) {
      insert.execute([
        'SKU-${(i % 5000).toString().padLeft(4, '0')}',
        20200101 + (i % 3650),
        i % 20,
        500 + ((i * 37) % 250000),
        1000 + ((i * 13) % 25000),
      ]);
    }
    insert.close();
    db.execute('COMMIT;');
    insertWatch.stop();

    final migrationWatch = Stopwatch()..start();
    db.execute(
      'ALTER TABLE benchmark_records '
      'ADD COLUMN migration_marker INTEGER NOT NULL DEFAULT 0;',
    );
    db.execute('CREATE INDEX idx_benchmark_code ON benchmark_records(code);');
    db.execute(
      'CREATE INDEX idx_benchmark_date_id '
      'ON benchmark_records(business_date DESC, id DESC);',
    );
    db.execute('PRAGMA user_version = 2;');
    migrationWatch.stop();

    final lookup = _measure(
      40,
      () => db.select(
        'SELECT id, amount_minor FROM benchmark_records '
        'WHERE code = ? ORDER BY id DESC LIMIT 20;',
        ['SKU-0123'],
      ),
    );
    final filtered = _measure(
      40,
      () => db.select(
        'SELECT category, SUM(amount_minor) AS total '
        'FROM benchmark_records WHERE business_date BETWEEN ? AND ? '
        'GROUP BY category ORDER BY category;',
        [20230101, 20231231],
      ),
    );
    final keyset = _measure(
      40,
      () => db.select(
        'SELECT id, business_date FROM benchmark_records '
        'WHERE business_date < ? OR '
        '(business_date = ? AND id < ?) '
        'ORDER BY business_date DESC, id DESC LIMIT 30;',
        [20231231, 20231231, rowCount],
      ),
    );
    final transactionInsert = _measure(20, () {
      db.execute('BEGIN IMMEDIATE;');
      final statement = db.prepare(
        'INSERT INTO benchmark_records '
        '(code, business_date, category, amount_minor, quantity_milli, migration_marker) '
        'VALUES (?, ?, ?, ?, ?, 0);',
      );
      for (var i = 0; i < 100; i++) {
        statement.execute([
          'BENCH-${i.toString().padLeft(3, '0')}',
          20261207,
          i % 20,
          1000 + i,
          1000,
        ]);
      }
      statement.close();
      db.execute('COMMIT;');
    });

    db.execute('PRAGMA wal_checkpoint(TRUNCATE);');
    return {
      'rows': rowCount,
      'insertTransactionMs': _durationMs(insertWatch.elapsedMicroseconds),
      'migrationMs': _durationMs(migrationWatch.elapsedMicroseconds),
      'indexedLookup': lookup,
      'filteredQuery': filtered,
      'keysetPagination': keyset,
      'atomicInsert100Rows': transactionInsert,
      'databaseBytes': dbFile.lengthSync(),
      'walBytes': walFile.existsSync() ? walFile.lengthSync() : 0,
      'rssBytes': ProcessInfo.currentRss,
      'conditions': {
        'encrypted': true,
        'journalMode': 'WAL',
        'synchronous': 'FULL',
        'iterationsPerQuery': 40,
        'insertIterations': 20,
      },
    };
  } finally {
    db.close();
  }
}

Map<String, double> _measure(int iterations, void Function() operation) {
  for (var i = 0; i < 5; i++) {
    operation();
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
    'medianMs': _durationMs(samples[samples.length ~/ 2]),
    'p95Ms': _durationMs(samples[p95Index]),
    'maxMs': _durationMs(samples.last),
  };
}

double _durationMs(int microseconds) => microseconds / 1000;
