import 'dart:io';

import '../../core/errors/app_error.dart';
import '../../services/security/security_contracts.dart';
import 'app_database.dart';

/// Opens the one production database without ever replacing an existing file.
final class ProductionDatabaseBootstrap {
  const ProductionDatabaseBootstrap(this.storage);

  final SecureStorage storage;

  Future<AppDatabase> open(File file) async {
    final exists = await file.exists();
    final key = await storage.databaseKey(existingDatabase: exists);
    if (key.isEmpty) {
      throw const DatabaseFailure('database_key_unavailable');
    }
    return AppDatabase.encryptedFile(
      file: file,
      passphrase: key,
      runInBackground: true,
    );
  }
}
