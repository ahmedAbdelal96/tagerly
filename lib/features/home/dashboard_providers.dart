import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap/app_providers.dart';
import '../../data/repositories/backend_read_contracts.dart';
import '../../data/repositories/backend_read_repository.dart';
import '../../data/repositories/report_contracts.dart';
import '../../data/repositories/report_read_repository.dart';
import '../../data/repositories/reconciliation_read_contracts.dart';
import '../../data/repositories/reconciliation_read_repository.dart';

/// Current calendar month [ReportPeriod] using YYYYMMDD integer business dates.
ReportPeriod currentMonthReportPeriod([DateTime? now]) {
  final dt = now ?? DateTime.now();
  final start = dt.year * 10000 + dt.month * 100 + 1;
  final nextMonth = dt.month == 12
      ? DateTime(dt.year + 1, 1, 1)
      : DateTime(dt.year, dt.month + 1, 1);
  final endExclusive =
      nextMonth.year * 10000 + nextMonth.month * 100 + nextMonth.day;
  return ReportPeriod(
    startBusinessDate: start,
    endBusinessDateExclusive: endExclusive,
  );
}

/// Real dashboard read model fetched strictly through [LicensedDatabaseSession].
final dashboardReportProvider = FutureProvider<DashboardReport>((ref) async {
  final session = await ref.watch(licensedDatabaseSessionProvider.future);
  final period = currentMonthReportPeriod();
  return session.read((db) => ReportReadRepository(db).fetchDashboard(period));
});

final recentDashboardDocumentsProvider = FutureProvider<DocumentHistoryPage>((
  ref,
) async {
  final session = await ref.watch(licensedDatabaseSessionProvider.future);
  return session.read(
    (db) => BackendReadRepository(db).fetchDocumentHistory(limit: 3),
  );
});

final latestCashReconciliationProvider =
    FutureProvider<LatestCashReconciliation?>((ref) async {
      final session = await ref.watch(licensedDatabaseSessionProvider.future);
      return session.read(
        (db) =>
            ReconciliationReadRepository(db).fetchLatestCashReconciliation(),
      );
    });
