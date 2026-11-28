package com.raasta.raasta

import android.app.Activity
import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

/// File share/pick ka native pul (backup + progress card ke liye) —
/// koi plugin nahi, isliye APK halka rehta hai aur INTERNET
/// permission ki zaroorat nahi padti.
class MainActivity : FlutterActivity() {
    private var pendingPick: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "raasta/files")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "shareFile" -> {
                        val path = call.argument<String>("path")
                        val text = call.argument<String>("text") ?: ""
                        if (path == null) {
                            result.error("no_path", "path missing", null)
                        } else {
                            shareFile(path, text)
                            result.success(null)
                        }
                    }
                    "pickFile" -> {
                        if (pendingPick != null) {
                            result.error("busy", "a pick is already open", null)
                        } else {
                            pendingPick = result
                            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                                addCategory(Intent.CATEGORY_OPENABLE)
                                type = "*/*"
                            }
                            startActivityForResult(intent, 4107)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun shareFile(path: String, text: String) {
        val file = File(path)
        val uri: Uri = FileProvider.getUriForFile(
            this, "$packageName.fileprovider", file
        )
        val mime = when (file.extension.lowercase()) {
            "png", "jpg", "jpeg", "webp" -> "image/${file.extension.lowercase()}"
            "json" -> "application/json"
            else -> "application/octet-stream"
        }
        val intent = Intent(Intent.ACTION_SEND).apply {
            type = mime
            putExtra(Intent.EXTRA_STREAM, uri)
            if (text.isNotEmpty()) putExtra(Intent.EXTRA_TEXT, text)
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        startActivity(Intent.createChooser(intent, null))
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != 4107) return
        val result = pendingPick ?: return
        pendingPick = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return
        }
        try {
            val out = File(cacheDir, "picked_backup.json")
            contentResolver.openInputStream(uri)?.use { input ->
                out.outputStream().use { input.copyTo(it) }
            }
            result.success(out.absolutePath)
        } catch (e: Exception) {
            result.success(null)
        }
    }
}
