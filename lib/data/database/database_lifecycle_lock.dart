import 'dart:io';

/// Serializes maintenance operations that may run in separate isolates or
/// Android processes (migration, backup and restore).
Future<T> withDatabaseLifecycleLock<T>({
  required File databaseFile,
  required Future<T> Function() action,
}) async {
  final lockFile = File('${databaseFile.path}.lifecycle.lock');
  await lockFile.parent.create(recursive: true);
  final handle = await lockFile.open(mode: FileMode.append);
  try {
    final deadline = DateTime.now().add(const Duration(seconds: 30));
    while (true) {
      try {
        await handle.lock(FileLock.exclusive);
        break;
      } on FileSystemException {
        if (DateTime.now().isAfter(deadline)) rethrow;
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
    }
    return await action();
  } finally {
    // Closing the locked handle releases the OS lock. Explicit unlock is not
    // used because Windows can report the range as already released during
    // close/error unwinding.
    await handle.close();
  }
}
