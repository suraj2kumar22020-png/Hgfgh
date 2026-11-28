package com.raasta.raasta

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

/// Home-screen widget (v4 F20): Aaj ka Kadam + exam countdown.
/// Data Dart taraf se `home_widget` package ke zariye aata hai
/// (keys: aaj_ka_kadam, exam_countdown). Tap par app khulta hai.
class HomeScreenWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.home_widget_layout).apply {
                val title = widgetData.getString("widget_title", null)
                    ?: "💧 Today's Step"
                val kadam = widgetData.getString("aaj_ka_kadam", null)
                    ?: "Open Raasta — see your next step"
                val countdown = widgetData.getString("exam_countdown", null) ?: ""
                setTextViewText(R.id.widget_title, title)
                setTextViewText(R.id.widget_kadam, kadam)
                setTextViewText(R.id.widget_countdown, countdown)
                val pendingIntent = HomeWidgetLaunchIntent.getActivity(
                    context,
                    MainActivity::class.java
                )
                setOnClickPendingIntent(R.id.widget_root, pendingIntent)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
