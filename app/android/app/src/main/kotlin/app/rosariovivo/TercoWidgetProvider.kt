package app.rosariovivo

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import org.json.JSONArray
import org.json.JSONObject
import java.util.Calendar

/** Atalho do terço: mostra os mistérios de hoje e abre a aba do terço. */
class TercoWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val hoje = hoje()
        val textos = leTextos(widgetData.getString("textos", null))
        val (titulo, cor) = achaDia(widgetData.getString("dias", null), hoje)
            ?: Pair(tituloDoDiaDaSemana(context, textos), "#1F3A5F")

        appWidgetIds.forEach { id ->
            val views = RemoteViews(context.packageName, R.layout.terco_widget).apply {
                setTextViewText(R.id.terco_titulo, titulo)
                textos?.optString("hoje")?.takeIf { it.isNotEmpty() }?.let {
                    setTextViewText(R.id.terco_hoje, it)
                }
                setInt(R.id.terco_faixa, "setBackgroundColor", corOuPadrao(cor))
                val toque = HomeWidgetLaunchIntent.getActivity(
                    context,
                    MainActivity::class.java,
                    Uri.parse("rosariovivo://terco"),
                )
                setOnClickPendingIntent(R.id.terco_root, toque)
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }

    private fun hoje(): String {
        val c = Calendar.getInstance()
        return "%04d-%02d-%02d".format(
            c.get(Calendar.YEAR), c.get(Calendar.MONTH) + 1, c.get(Calendar.DAY_OF_MONTH),
        )
    }

    private fun achaDia(json: String?, hoje: String): Pair<String, String>? {
        if (json == null) return null
        return try {
            val lista = JSONArray(json)
            for (i in 0 until lista.length()) {
                val d = lista.getJSONObject(i)
                if (d.getString("date") == hoje) {
                    return Pair(d.getString("title"), d.getString("color"))
                }
            }
            null
        } catch (e: Exception) {
            null
        }
    }

    /** Textos no idioma do app, gravados pelo Dart. */
    private fun leTextos(json: String?): JSONObject? =
        try {
            if (json == null) null else JSONObject(json)
        } catch (e: Exception) {
            null
        }

    /** Sem dados do app (ou dados velhos): usa o dia da semana. */
    private fun tituloDoDiaDaSemana(context: Context, textos: JSONObject?): String {
        val chave = when (Calendar.getInstance().get(Calendar.DAY_OF_WEEK)) {
            Calendar.MONDAY, Calendar.SATURDAY -> "gozosos"
            Calendar.TUESDAY, Calendar.FRIDAY -> "dolorosos"
            Calendar.THURSDAY -> "luminosos"
            else -> "gloriosos"
        }
        val doApp = textos?.optString(chave)
        if (!doApp.isNullOrEmpty()) return doApp
        val id = when (Calendar.getInstance().get(Calendar.DAY_OF_WEEK)) {
            Calendar.MONDAY, Calendar.SATURDAY -> R.string.terco_widget_gozosos
            Calendar.TUESDAY, Calendar.FRIDAY -> R.string.terco_widget_dolorosos
            Calendar.THURSDAY -> R.string.terco_widget_luminosos
            else -> R.string.terco_widget_gloriosos
        }
        return context.getString(id)
    }

    private fun corOuPadrao(cor: String): Int =
        try {
            Color.parseColor(cor)
        } catch (e: IllegalArgumentException) {
            Color.parseColor("#1F3A5F")
        }
}
