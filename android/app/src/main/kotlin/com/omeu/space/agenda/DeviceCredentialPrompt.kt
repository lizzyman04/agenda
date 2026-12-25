package com.omeu.space.agenda

import android.app.Activity
import android.app.KeyguardManager
import android.content.ActivityNotFoundException
import android.content.Context
import android.hardware.biometrics.BiometricManager
import android.hardware.biometrics.BiometricPrompt
import android.hardware.fingerprint.FingerprintManager
import android.os.Build
import android.os.CancellationSignal
import androidx.activity.result.contract.ActivityResultContracts
import androidx.annotation.RequiresApi
import androidx.fragment.app.FragmentActivity
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * Asks for the device PIN, pattern or password alone (D-06). A fingerprint or
 * face must never pass: this runs only when the user turned biometric unlock
 * off.
 *
 * Replies `success`, `cancelled`, `noCredential` or `unsupported`, exactly
 * once per call. `unsupported` means that this Android version cannot promise
 * a credential-only check right now; nothing is shown then.
 *
 * Create it while the activity is being constructed: the result launcher must
 * be registered before the activity starts.
 */
class DeviceCredentialPrompt(private val activity: FragmentActivity) {
    private var pending: MethodChannel.Result? = null

    private val confirmScreen = activity.registerForActivityResult(
        ActivityResultContracts.StartActivityForResult()
    ) { result ->
        reply(if (result.resultCode == Activity.RESULT_OK) "success" else "cancelled")
    }

    fun handle(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "confirm") {
            result.notImplemented()
            return
        }
        val title = (call.arguments as? Map<*, *>)?.get("title") as? String
        val reason = (call.arguments as? Map<*, *>)?.get("reason") as? String
        if (title.isNullOrEmpty() || reason.isNullOrEmpty()) {
            result.error("bad_args", null, null)
            return
        }
        if (pending != null) {
            result.success("cancelled")
            return
        }
        pending = result
        val keyguard =
            activity.getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
        when {
            keyguard == null || !keyguard.isDeviceSecure -> reply("noCredential")
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.R -> showPrompt(title, reason)
            // The confirm screen of these versions also takes an enrolled
            // biometric, and no public API turns that off.
            mayHaveBiometric() -> reply("unsupported")
            else -> showConfirmScreen(keyguard, title, reason)
        }
    }

    private fun reply(answer: String) {
        val result = pending ?: return
        pending = null
        result.success(answer)
    }

    @RequiresApi(Build.VERSION_CODES.R)
    private fun showPrompt(title: String, reason: String) {
        val callback = object : BiometricPrompt.AuthenticationCallback() {
            override fun onAuthenticationSucceeded(result: BiometricPrompt.AuthenticationResult) {
                val byCredential = result.authenticationType ==
                    BiometricPrompt.AUTHENTICATION_RESULT_TYPE_DEVICE_CREDENTIAL
                reply(if (byCredential) "success" else "cancelled")
            }

            override fun onAuthenticationError(errorCode: Int, errString: CharSequence?) {
                val none = errorCode == BiometricPrompt.BIOMETRIC_ERROR_NO_DEVICE_CREDENTIAL
                reply(if (none) "noCredential" else "cancelled")
            }
        }
        try {
            BiometricPrompt.Builder(activity)
                .setTitle(title)
                .setDescription(reason)
                .setAllowedAuthenticators(BiometricManager.Authenticators.DEVICE_CREDENTIAL)
                .build()
                .authenticate(CancellationSignal(), activity.mainExecutor, callback)
        } catch (e: RuntimeException) {
            reply("cancelled")
        }
    }

    // Whether a biometric is, or may be, enrolled (API 24 to 29). Any doubt
    // counts as enrolled. The newer checks do not exist on these versions,
    // hence the deprecated calls.
    @Suppress("DEPRECATION")
    private fun mayHaveBiometric(): Boolean = try {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            when (activity.getSystemService(BiometricManager::class.java)?.canAuthenticate()) {
                BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED,
                BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE -> false
                else -> true
            }
        } else {
            activity.getSystemService(FingerprintManager::class.java)
                ?.hasEnrolledFingerprints() ?: false
        }
    } catch (e: SecurityException) {
        true
    }

    // Deprecated since API 29, but the only credential screen below API 30.
    @Suppress("DEPRECATION")
    private fun showConfirmScreen(keyguard: KeyguardManager, title: String, reason: String) {
        val intent = keyguard.createConfirmDeviceCredentialIntent(title, reason)
        if (intent == null) {
            reply("noCredential")
            return
        }
        try {
            confirmScreen.launch(intent)
        } catch (e: ActivityNotFoundException) {
            reply("cancelled")
        }
    }
}
