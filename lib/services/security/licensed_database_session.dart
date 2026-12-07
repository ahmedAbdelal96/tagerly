import '../../data/database/app_database.dart';
import 'security_contracts.dart';

/// Composition-boundary wrapper for ordinary protected database work.
/// Activation/recovery can still open the database without this wrapper, but
/// financial commands and business reads must pass through it.
final class LicensedDatabaseSession {
  const LicensedDatabaseSession({required this.database, required this.gate});

  final AppDatabase database;
  final ProtectedOperationGate gate;

  Future<T> read<T>(Future<T> Function(AppDatabase database) action) async {
    await gate.requireActive();
    return action(database);
  }

  Future<T> write<T>(Future<T> Function(AppDatabase database) action) async {
    await gate.requireActive();
    return action(database);
  }
}
