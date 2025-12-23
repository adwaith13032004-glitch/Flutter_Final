package com.example.saathiai

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel.Result
import android.Manifest
import android.content.pm.PackageManager
import android.telephony.SmsManager
import androidx.core.content.ContextCompat
import androidx.core.app.ActivityCompat
import android.widget.Toast

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.saathiai/sms"
    private val SMS_PERMISSION_CODE = 101

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { 
            call: MethodCall, result: Result ->
            
            when (call.method) {
                "sendSMS" -> {
                    val phoneNumber = call.argument<String>("phoneNumber")
                    val message = call.argument<String>("message")
                    
                    if (phoneNumber != null && message != null) {
                        sendSMS(phoneNumber, message, result)
                    } else {
                        result.error("INVALID_PARAMS", "Phone number or message is null", null)
                    }
                }
                else -> result.notImplemented()
            }
        }
    }
    
    private fun sendSMS(phoneNumber: String, message: String, result: Result) {
        // Check SMS permission
        if (ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.SEND_SMS
            ) != PackageManager.PERMISSION_GRANTED
        ) {
            // Request permission
            ActivityCompat.requestPermissions(
                this,
                arrayOf(Manifest.permission.SEND_SMS),
                SMS_PERMISSION_CODE
            )
            result.error("PERMISSION_DENIED", "SMS permission not granted", null)
            return
        }
        
        try {
            val smsManager: SmsManager = SmsManager.getDefault()
            
            // Split long messages if needed
            val parts = smsManager.divideMessage(message)
            
            // Send multipart SMS if message is too long
            if (parts.size > 1) {
                smsManager.sendMultipartTextMessage(
                    phoneNumber,
                    null,
                    parts,
                    null,
                    null
                )
            } else {
                smsManager.sendTextMessage(
                    phoneNumber,
                    null,
                    message,
                    null,
                    null
                )
            }
            
            // Show toast for confirmation (optional)
            runOnUiThread {
                Toast.makeText(
                    this,
                    "Emergency SMS sent to $phoneNumber",
                    Toast.LENGTH_SHORT
                ).show()
            }
            
            result.success("SMS_SENT_SUCCESSFULLY")
            
        } catch (e: Exception) {
            result.error("SMS_SEND_FAILED", e.message, null)
            e.printStackTrace()
        }
    }
    
    // Handle permission request result
    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        
        if (requestCode == SMS_PERMISSION_CODE) {
            if (grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                // Permission granted
                Toast.makeText(this, "SMS permission granted", Toast.LENGTH_SHORT).show()
            } else {
                Toast.makeText(this, "SMS permission denied", Toast.LENGTH_SHORT).show()
            }
        }
    }
}