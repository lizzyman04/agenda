package com.lizzyman04.agenda

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.ComponentName
import android.content.Intent
import android.os.Build

/**
 * The auto-start pages that some makers add to Android. While an app is not
 * allowed there, its alarms are dropped once it is swiped away.
 *
 * These pages are not a public API and move between versions, so every intent
 * is only an attempt. The Transsion one (Infinix, Tecno, itel) was checked on
 * an Infinix X6831 with Android 13.
 */
object AutoStart {
    private val transsion = listOf(
        Intent("com.cyin.himgr.applicationmanager.view.activities.AUTO_START_ACTIVITY")
            .setPackage("com.transsion.phonemaster"),
    )
    private val xiaomi = listOf(
        page("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"),
    )
    private val oppo = listOf(
        page("com.coloros.safecenter", "com.coloros.safecenter.startupapp.StartupAppListActivity"),
        page("com.oppo.safe", "com.oppo.safe.permission.startup.StartupAppListActivity"),
    )
    private val vivo = listOf(
        page("com.vivo.permissionmanager", "com.vivo.permissionmanager.activity.BgStartUpManagerActivity"),
    )
    private val huawei = listOf(
        page("com.huawei.systemmanager", "com.huawei.systemmanager.startupmgr.ui.StartupNormalAppListActivity"),
    )

    private val pages: List<Intent>?
        get() = when (Build.MANUFACTURER.lowercase()) {
            "infinix", "tecno", "itel", "transsion" -> transsion
            "xiaomi", "redmi", "poco" -> xiaomi
            "oppo", "realme" -> oppo
            "vivo", "iqoo" -> vivo
            "huawei" -> huawei
            else -> null
        }

    fun isManaged(): Boolean = pages != null

    /** Opens the first page that exists here; false when none does. */
    fun open(activity: Activity): Boolean = pages.orEmpty().any { intent ->
        try {
            activity.startActivity(intent)
            true
        } catch (e: ActivityNotFoundException) {
            false
        } catch (e: SecurityException) {
            false
        }
    }

    private fun page(pkg: String, name: String) =
        Intent().setComponent(ComponentName(pkg, name))
}
