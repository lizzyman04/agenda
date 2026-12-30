import Flutter
import LocalAuthentication
import Security
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    excludeUserDataFromBackup()
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // Keeps the Isar database and the plaintext safety backups out of iCloud and
  // iTunes backup (D-13). Excluding a directory excludes everything
  // beneath it. Failures are ignored so launch is never blocked.
  private func excludeUserDataFromBackup() {
    guard var documents = FileManager.default.urls(
      for: .documentDirectory, in: .userDomainMask).first else { return }
    var backups = documents.appendingPathComponent("backups", isDirectory: true)
    try? FileManager.default.createDirectory(
      at: backups, withIntermediateDirectories: true)
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    try? documents.setResourceValues(values)
    try? backups.setResourceValues(values)
  }

  private var systemSettingsChannel: FlutterMethodChannel?
  private var appPrivacyChannel: FlutterMethodChannel?
  private var deviceCredentialChannel: FlutterMethodChannel?
  private var helpChannel: FlutterMethodChannel?

  // The running passcode check. Kept until its reply: releasing the context
  // would dismiss the sheet.
  private var credentialContext: LAContext?

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    // Opens the app's page in the system Settings app. No arguments from Dart
    // reach the URL.
    let channel = FlutterMethodChannel(
      name: "agenda/system_settings",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "openNotificationSettings":
        guard let url = URL(string: UIApplication.openSettingsURLString) else {
          result(false)
          return
        }
        UIApplication.shared.open(url, options: [:]) { opened in result(opened) }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    systemSettingsChannel = channel

    // Native privacy shield (D-04): arms the App Switcher cover in
    // SceneDelegate. Only a Bool argument is accepted; anything else is
    // rejected, never interpreted.
    let privacy = FlutterMethodChannel(
      name: "agenda/app_privacy",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())
    privacy.setMethodCallHandler { call, result in
      switch call.method {
      case "setSecure":
        guard let secure = call.arguments as? Bool else {
          result(FlutterError(code: "bad_args", message: nil, details: nil))
          return
        }
        PrivacyShield.enabled = secure
        result(true)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    appPrivacyChannel = privacy

    // Passcode-only check for forgot PIN (D-06). iOS shows only the reason;
    // the title is for Android.
    let credential = FlutterMethodChannel(
      name: "agenda/device_credential",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())
    credential.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "confirm":
        guard let arguments = call.arguments as? [String: Any],
          let reason = arguments["reason"] as? String, !reason.isEmpty
        else {
          result(FlutterError(code: "bad_args", message: nil, details: nil))
          return
        }
        guard let self = self else {
          result("cancelled")
          return
        }
        self.confirmPasscode(reason: reason, result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    deviceCredentialChannel = credential

    // Opens the guides in the browser. Dart only picks the language.
    let help = FlutterMethodChannel(
      name: "agenda/help",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())
    help.setMethodCallHandler { call, result in
      switch call.method {
      case "openGuides":
        let page = call.arguments as? Bool == true ? "pt/guide/" : "guide/"
        guard let url = URL(string: "https://lizzyman04.com/agenda/" + page) else {
          result(false)
          return
        }
        UIApplication.shared.open(url, options: [:]) { opened in result(opened) }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    helpChannel = help
  }

  // Asks for the device passcode through an access control that allows the
  // passcode alone. The ready-made authentication policies are not used for
  // the prompt: each one that takes the passcode also takes Face ID or
  // Touch ID, which the user has turned off here.
  private func confirmPasscode(reason: String, result: @escaping FlutterResult) {
    guard credentialContext == nil else {
      result("cancelled")
      return
    }
    let context = LAContext()
    var error: NSError?
    // Only asks whether a passcode exists; shows nothing.
    guard context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) else {
      let none = error?.code == LAError.Code.passcodeNotSet.rawValue
      result(none ? "noCredential" : "cancelled")
      return
    }
    guard
      let access = SecAccessControlCreateWithFlags(
        nil, kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly, .devicePasscode, nil)
    else {
      result("cancelled")
      return
    }
    credentialContext = context
    context.evaluateAccessControl(
      access, operation: .useItem, localizedReason: reason
    ) { [weak self] success, _ in
      DispatchQueue.main.async {
        self?.credentialContext = nil
        result(success ? "success" : "cancelled")
      }
    }
  }
}
