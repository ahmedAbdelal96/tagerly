package com.devspherex.tagerly

import android.content.Context
import androidx.work.CoroutineWorker
import androidx.work.WorkerParameters
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.embedding.engine.loader.FlutterLoader
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.withTimeout

class TagerlyBackupWorker(
    appContext: Context,
    workerParams: WorkerParameters,
) : CoroutineWorker(appContext, workerParams) {
    override suspend fun doWork(): Result {
        val loader = FlutterLoader()
        return try {
            loader.startInitialization(applicationContext)
            loader.ensureInitializationComplete(applicationContext, emptyArray())
            val engine = FlutterEngine(applicationContext)
            try {
                GeneratedPluginRegistrant.registerWith(engine)
                TagerlySecureStorageChannel.register(applicationContext, engine)
                val completion = CompletableDeferred<Boolean>()
                val channel = MethodChannel(
                    engine.dartExecutor.binaryMessenger,
                    "com.devspherex.tagerly/backup_worker",
                )
                engine.dartExecutor.executeDartEntrypoint(
                    DartExecutor.DartEntrypoint(
                        loader.findAppBundlePath(),
                        "tagerlyBackupWorker",
                    ),
                )
                channel.invokeMethod(
                    "runAutomaticBackup",
                    null,
                    object : MethodChannel.Result {
                        override fun success(result: Any?) {
                            completion.complete(result == true)
                        }

                        override fun error(code: String, message: String?, details: Any?) {
                            completion.complete(false)
                        }

                        override fun notImplemented() {
                            completion.complete(false)
                        }
                    },
                )
                val successful = withTimeout(5 * 60 * 1000L) { completion.await() }
                if (successful) {
                    TagerlyBackupScheduler.schedule(applicationContext)
                    Result.success()
                } else {
                    Result.retry()
                }
            } finally {
                engine.destroy()
            }
        } catch (_: Exception) {
            Result.retry()
        }
    }
}
