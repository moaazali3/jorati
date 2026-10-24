package com.example.medication_reminder

import android.app.NotificationManager
import android.content.Intent
import android.media.AudioAttributes
import android.media.Ringtone
import android.media.RingtoneManager
import android.net.Uri
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var alarmRingtone: Ringtone? = null
    private var pendingSoundPickerResult: MethodChannel.Result? = null
    private val soundPickerRequestCode = 4817

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.example.medication_reminder/alarm_audio",
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "pickAlarmSound" -> {
                    if (pendingSoundPickerResult != null) {
                        result.error("PICKER_BUSY", "Sound picker is already open", null)
                        return@setMethodCallHandler
                    }
                    val intent = Intent(RingtoneManager.ACTION_RINGTONE_PICKER).apply {
                        putExtra(RingtoneManager.EXTRA_RINGTONE_TYPE, RingtoneManager.TYPE_ALARM)
                        putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_DEFAULT, true)
                        putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_SILENT, false)
                        call.argument<String>("uri")?.let {
                            putExtra(RingtoneManager.EXTRA_RINGTONE_EXISTING_URI, Uri.parse(it))
                        }
                    }
                    try {
                        pendingSoundPickerResult = result
                        startActivityForResult(intent, soundPickerRequestCode)
                    } catch (error: Exception) {
                        pendingSoundPickerResult = null
                        result.error("SOUND_PICKER_FAILED", error.message, null)
                    }
                }
                "canUseFullScreenIntent" -> {
                    val allowed = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                        getSystemService(NotificationManager::class.java)
                            .canUseFullScreenIntent()
                    } else {
                        true
                    }
                    result.success(allowed)
                }
                "play" -> {
                    try {
                        if (alarmRingtone?.isPlaying != true) {
                            val alarmUri = call.argument<String>("uri")?.let(Uri::parse)
                                ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
                                ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
                            alarmRingtone = alarmUri?.let {
                                RingtoneManager.getRingtone(this, it)
                            }
                            alarmRingtone?.let { ringtone ->
                                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                                    ringtone.isLooping = true
                                    ringtone.setAudioAttributes(
                                        AudioAttributes.Builder()
                                            .setUsage(AudioAttributes.USAGE_ALARM)
                                            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                                            .build(),
                                    )
                                }
                                ringtone.play()
                            }
                        }
                        result.success(null)
                    } catch (error: Exception) {
                        result.error("ALARM_SOUND_FAILED", error.message, null)
                    }
                }
                "stop" -> {
                    alarmRingtone?.stop()
                    alarmRingtone = null
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    @Deprecated("Deprecated in Android, retained for the system ringtone picker result")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode == soundPickerRequestCode) {
            val pendingResult = pendingSoundPickerResult
            pendingSoundPickerResult = null
            if (resultCode != RESULT_OK || data == null) {
                pendingResult?.success(null)
            } else {
                val uri = data.getParcelableExtra<Uri>(RingtoneManager.EXTRA_RINGTONE_PICKED_URI)
                    ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
                val title = uri?.let { RingtoneManager.getRingtone(this, it)?.getTitle(this) }
                    ?: "Default alarm sound"
                pendingResult?.success(mapOf("uri" to uri?.toString(), "title" to title))
            }
            return
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onDestroy() {
        alarmRingtone?.stop()
        alarmRingtone = null
        super.onDestroy()
    }
}
