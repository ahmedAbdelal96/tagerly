package com.devspherex.tagerly

import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    private val backupChannelName = "com.devspherex.tagerly/backup"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        TagerlySecureStorageChannel.register(this, flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, backupChannelName)
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "shareBackup" -> {
                            val path = call.argument<String>("path")
                                ?: throw IllegalArgumentException("backup_path_required")
                            val file = File(path).canonicalFile
                            val allowed = File(filesDir, "backups/manual_exports").canonicalFile
                            if (!file.path.startsWith("${allowed.path}${File.separator}") ||
                                !file.name.endsWith(".tagerlybackup") || !file.isFile
                            ) {
                                throw IllegalArgumentException("backup_path_not_allowed")
                            }
                            val uri: Uri = FileProvider.getUriForFile(
                                this,
                                "$packageName.backup.provider",
                                file,
                            )
                            val send = Intent(Intent.ACTION_SEND).apply {
                                type = "application/octet-stream"
                                putExtra(Intent.EXTRA_STREAM, uri)
                                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                            }
                            startActivity(Intent.createChooser(send, null))
                            result.success(true)
                        }
                        "scheduleDailyAutomaticBackup" -> {
                            TagerlyBackupScheduler.schedule(this)
                            result.success(true)
                        }
                        else -> result.notImplemented()
                    }
                } catch (error: Exception) {
                    result.error("backup_platform_error", error.message, null)
                }
            }
    }
}
