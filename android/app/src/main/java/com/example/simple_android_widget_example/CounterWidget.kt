package com.example.simple_android_widget_example

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.util.Log
import android.widget.RemoteViews
import android.widget.Toast
import kotlin.math.log

/**
 * Implementation of App Widget functionality.
 */
class CounterWidget : AppWidgetProvider() {

    companion object {
        private const val ACTION_ADD  = "com.example.simple_android_widget_example.ACTION_ADD"
        private const val ACTION_REST = "com.example.simple_android_widget_example.ACTION_REST"
    }
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        // There may be multiple widgets active, so update all of them
  
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName,R.layout.counter_widget)

            //Intent para boton "+"
            // "+" -> Broadcast a este mismo provider
            val addIntent = Intent(context, CounterWidget::class.java).apply { action = ACTION_ADD }
            val addPI = PendingIntent.getBroadcast(
                context, 100, addIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.btnAdd, addPI)

            // "-" -> Broadcast a este mismo provider
            val restIntent = Intent(context, CounterWidget::class.java).apply { action = ACTION_REST }
            val restPI = PendingIntent.getBroadcast(
                context, 101, restIntent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.btnRest, restPI)


            updateAppWidget(context, appWidgetManager, appWidgetId,views)
      }
    }

    override fun onReceive(context: Context?, intent: Intent?) {
        super.onReceive(context, intent)
        val ctx = context ?: return
        StorageHelper.initialize(context)

        Log.d("MyWidget", "onReceive action=${intent?.action}")
        when (intent?.action) {
            ACTION_ADD  -> {
               val currentCounter = StorageHelper.getInt("counter")
                StorageHelper.setValue("counter",currentCounter+1)
                refreshAllWidgets(ctx)

            }
            ACTION_REST -> {
                val currentCounter = StorageHelper.getInt("counter")
                StorageHelper.setValue("counter",currentCounter-1)
                refreshAllWidgets(ctx)
            }
        }
    }
    override fun onEnabled(context: Context) {
        StorageHelper.initialize(context)
        // Enter relevant functionality for when the first widget is created
    }

    override fun onDisabled(context: Context) {
        // Enter relevant functionality for when the last widget is disabled
    }
}

internal fun updateAppWidget(
    context: Context,
    appWidgetManager: AppWidgetManager,
    appWidgetId: Int,
    views: RemoteViews
) {
    val widgetText = StorageHelper.getInt("counter")
    views.setTextViewText(R.id.appwidget_text, widgetText.toString())
    // Instruct the widget manager to update the widget
    appWidgetManager.updateAppWidget(appWidgetId, views)
}

private fun refreshAllWidgets(context: Context) {
    val appWidgetManager = AppWidgetManager.getInstance(context)
    val component = ComponentName(context, CounterWidget::class.java)
    val ids = appWidgetManager.getAppWidgetIds(component)

    ids.forEach { appWidgetId ->
        // Usa tu helper conservando el mismo patrón
        val views = RemoteViews(context.packageName, R.layout.counter_widget)
        updateAppWidget(context, appWidgetManager, appWidgetId, views)
    }
}