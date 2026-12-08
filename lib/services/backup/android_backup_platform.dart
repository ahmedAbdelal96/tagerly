import 'dart:io';

import 'package:flutter/services.dart';

/// Android-only share and scheduling seam. It never sends to a named app.
final class AndroidBackupPlatform {
  AndroidBackupPlatform({MethodChannel? channel})
    : _channel =
          channel ?? const MethodChannel('com.devspherex.tagerly/backup');

  final MethodChannel _channel;

  Future<bool> scheduleDailyAutomaticBackup() async {
    if (!Platform.isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>(
            'scheduleDailyAutomaticBackup',
          ) ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<bool> share(File backup) async {
    if (!Platform.isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('shareBackup', <String, Object>{
            'path': backup.path,
          }) ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<bool> shareDiagnostics(File log) async {
    if (!Platform.isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>(
            'shareDiagnostics',
            <String, Object>{'path': log.path},
          ) ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<bool> save(File backup) async {
    if (!Platform.isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('saveBackup', <String, Object>{
            'path': backup.path,
          }) ??
          false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<String?> pickBackup() async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<String>('pickBackup');
    } on MissingPluginException {
      return null;
    }
  }
}
