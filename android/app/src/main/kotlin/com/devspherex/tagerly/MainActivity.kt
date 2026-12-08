package com.devspherex.tagerly

import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.FileOutputStream

class MainActivity : FlutterActivity() {
    private val backupChannelName = "com.devspherex.tagerly/backup"
    private val saveBackupRequestCode = 5101
    private val pickBackupRequestCode = 5102
    private var pendingBackupResult: MethodChannel.Result? = null
    private var pendingBackupSource: File? = null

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
                        "shareDiagnostics" -> {
                            val file = allowedDiagnosticFile(call.argument<String>("path"))
                            val uri: Uri = FileProvider.getUriForFile(
                                this,
                                "$packageName.backup.provider",
                                file,
                            )
                            val send = Intent(Intent.ACTION_SEND).apply {
                                type = "application/json"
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
                        "saveBackup" -> {
                            val file = allowedBackupFile(call.argument<String>("path"))
                            pendingBackupResult = result
                            pendingBackupSource = file
                            val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                                type = "application/octet-stream"
                                putExtra(Intent.EXTRA_TITLE, file.name)
                                addCategory(Intent.CATEGORY_OPENABLE)
                            }
                            startActivityForResult(intent, saveBackupRequestCode)
                        }
                        "pickBackup" -> {
                            pendingBackupResult = result
                            pendingBackupSource = null
                            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                                type = "application/octet-stream"
                                putExtra(Intent.EXTRA_MIME_TYPES, arrayOf("application/octet-stream", "*/*"))
                                addCategory(Intent.CATEGORY_OPENABLE)
                            }
                            startActivityForResult(intent, pickBackupRequestCode)
                        }
                        else -> result.notImplemented()
                    }
                } catch (error: Exception) {
                    result.error("backup_platform_error", error.message, null)
                }
            }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != saveBackupRequestCode && requestCode != pickBackupRequestCode) return
        val result = pendingBackupResult ?: return
        pendingBackupResult = null
        if (resultCode != RESULT_OK || data?.data == null) {
            result.success(null)
            return
        }
        try {
            if (requestCode == saveBackupRequestCode) {
                val source = pendingBackupSource
                    ?: throw IllegalStateException("backup_source_not_retained")
                contentResolver.openOutputStream(data.data!!).use { output ->
                    if (output == null) throw IllegalStateException("backup_output_unavailable")
                    source.inputStream().use { input -> input.copyTo(output) }
                }
                result.success(true)
                return
            }
            val importDirectory = File(filesDir, "backups/imports").apply { mkdirs() }
            val target = File(importDirectory, "selected_${System.currentTimeMillis()}.tagerlybackup")
            contentResolver.openInputStream(data.data!!).use { input ->
                if (input == null) throw IllegalStateException("backup_input_unavailable")
                FileOutputStream(target).use { output -> input.copyTo(output) }
            }
            result.success(target.canonicalPath)
        } catch (error: Exception) {
            result.error("backup_platform_error", error.message, null)
        } finally {
            pendingBackupSource = null
        }
    }

    private fun allowedBackupFile(path: String?): File {
        val raw = path ?: throw IllegalArgumentException("backup_path_required")
        val file = File(raw).canonicalFile
        val allowed = File(filesDir, "backups/manual_exports").canonicalFile
        if (!file.path.startsWith("${allowed.path}${File.separator}") ||
            !file.name.endsWith(".tagerlybackup") || !file.isFile
        ) {
            throw IllegalArgumentException("backup_path_not_allowed")
        }
        return file
    }

    private fun allowedDiagnosticFile(path: String?): File {
        val raw = path ?: throw IllegalArgumentException("diagnostic_path_required")
        val file = File(raw).canonicalFile
        val allowed = File(filesDir, "diagnostics/exports").canonicalFile
        if (!file.path.startsWith("${allowed.path}${File.separator}") ||
            !file.name.endsWith(".log") || !file.isFile
        ) {
            throw IllegalArgumentException("diagnostic_path_not_allowed")
        }
        return file
    }
}
