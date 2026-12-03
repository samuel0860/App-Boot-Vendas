package br.com.raizdev.achadinhopro

import android.app.NotificationChannel
import android.app.NotificationManager
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Canal das notificações push (Android 8+). O mesmo id está no AndroidManifest.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = getSystemService(NotificationManager::class.java)
            val channel = NotificationChannel("avisos", "Avisos do Achadinho Pro", NotificationManager.IMPORTANCE_HIGH)
            channel.description = "Bot parado, WhatsApp desconectado, limites e outros avisos importantes"
            manager.createNotificationChannel(channel)
        }
    }
}
