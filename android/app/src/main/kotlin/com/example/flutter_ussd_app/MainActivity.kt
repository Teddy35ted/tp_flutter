package com.example.flutter_ussd_app

import android.content.Intent
import android.net.Uri
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.flutter_ussd_app/ussd"

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "directCall" -> {
                    val code = call.argument<String>("code")
                    if (code != null) {
                        try {
                            // Encode le symbole # en %23 pour les codes USSD
                            val encodedCode = code.replace("#", "%23")
                            val intent = Intent(Intent.ACTION_CALL)
                            intent.data = Uri.parse("tel:$encodedCode")
                            startActivity(intent)
                            result.success(true)
                        } catch (e: Exception) {
                            result.error("CALL_FAILED", "Erreur lors de l'appel: ${e.message}", null)
                        }
                    } else {
                        result.error("INVALID_ARGUMENT", "Le code est requis", null)
                    }
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }
}
