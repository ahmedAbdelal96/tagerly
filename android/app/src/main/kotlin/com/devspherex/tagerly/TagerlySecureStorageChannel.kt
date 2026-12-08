package com.devspherex.tagerly

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.nio.charset.StandardCharsets
import java.security.KeyStore
import java.security.SecureRandom
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.spec.GCMParameterSpec

object TagerlySecureStorageChannel {
    private const val channelName = "com.devspherex.tagerly/security"
    private const val preferencesName = "tagerly_secure_values"
    private const val masterKeyAlias = "tagerly.keystore.master.v1"

    fun register(context: Context, flutterEngine: FlutterEngine) {
        val random = SecureRandom()
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "secureRead" -> result.success(
                            readValue(context, requireKey(call.argument<String>("key"))),
                        )
                        "secureWrite" -> {
                            val key = requireKey(call.argument<String>("key"))
                            val value = call.argument<String>("value")
                                ?: throw IllegalArgumentException("value_required")
                            writeValue(context, key, value, random)
                            result.success(null)
                        }
                        "secureDelete" -> {
                            if (!preferences(context).edit()
                                    .remove(requireKey(call.argument<String>("key")))
                                    .commit()) {
                                throw IllegalStateException("secure_storage_delete_failed")
                            }
                            result.success(null)
                        }
                        "installationId" -> {
                            val key = "installation.id"
                            val existing = readValue(context, key)
                            if (existing != null) {
                                result.success(existing)
                            } else {
                                val bytes = ByteArray(16)
                                random.nextBytes(bytes)
                                val generated = encode(bytes)
                                writeValue(context, key, generated, random)
                                result.success(generated)
                            }
                        }
                        "databaseKey" -> {
                            val existingDatabase = call.argument<Boolean>("existingDatabase") ?: true
                            val key = "database.key"
                            val existing = readValue(context, key)
                            if (existing != null) {
                                result.success(existing)
                            } else if (existingDatabase) {
                                throw IllegalStateException("database_key_unavailable")
                            } else {
                                val bytes = ByteArray(32)
                                random.nextBytes(bytes)
                                val generated = encode(bytes)
                                writeValue(context, key, generated, random)
                                result.success(generated)
                            }
                        }
                        else -> result.notImplemented()
                    }
                } catch (error: Exception) {
                    result.error("secure_storage_error", error.message, null)
                }
            }
    }

    private fun requireKey(value: String?): String {
        if (value.isNullOrBlank() || value.length > 128) {
            throw IllegalArgumentException("secure_key_invalid")
        }
        return value
    }

    private fun preferences(context: Context) =
        context.getSharedPreferences(preferencesName, Context.MODE_PRIVATE)

    private fun readValue(context: Context, key: String): String? {
        val encoded = preferences(context).getString(key, null) ?: return null
        val packed = Base64.decode(encoded, Base64.NO_WRAP)
        if (packed.size <= 12) throw IllegalStateException("secure_value_invalid")
        val nonce = packed.copyOfRange(0, 12)
        val ciphertext = packed.copyOfRange(12, packed.size)
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.DECRYPT_MODE, masterKey(), GCMParameterSpec(128, nonce))
        return String(cipher.doFinal(ciphertext), StandardCharsets.UTF_8)
    }

    private fun writeValue(context: Context, key: String, value: String, random: SecureRandom) {
        val nonce = ByteArray(12)
        random.nextBytes(nonce)
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.ENCRYPT_MODE, masterKey(), GCMParameterSpec(128, nonce))
        val ciphertext = cipher.doFinal(value.toByteArray(StandardCharsets.UTF_8))
        val packed = ByteArray(nonce.size + ciphertext.size)
        nonce.copyInto(packed, 0)
        ciphertext.copyInto(packed, nonce.size)
        if (!preferences(context).edit()
                .putString(key, Base64.encodeToString(packed, Base64.NO_WRAP))
                .commit()) {
            throw IllegalStateException("secure_storage_write_failed")
        }
    }

    private fun encode(bytes: ByteArray): String = Base64.encodeToString(
        bytes,
        Base64.URL_SAFE or Base64.NO_WRAP or Base64.NO_PADDING,
    )

    private fun masterKey(): java.security.Key {
        val keyStore = KeyStore.getInstance("AndroidKeyStore")
        keyStore.load(null)
        if (!keyStore.containsAlias(masterKeyAlias)) {
            val generator = KeyGenerator.getInstance(
                KeyProperties.KEY_ALGORITHM_AES,
                "AndroidKeyStore",
            )
            generator.init(
                KeyGenParameterSpec.Builder(
                    masterKeyAlias,
                    KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT,
                )
                    .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                    .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                    .setRandomizedEncryptionRequired(true)
                    .build(),
            )
            generator.generateKey()
        }
        return keyStore.getKey(masterKeyAlias, null)
    }
}
