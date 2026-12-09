import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    registerDeviceChannel()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /// `rushd_studio/device` → `name`: the model identifier (e.g. "iPhone17,3"),
  /// sent as X-Device-Name on sign-in so support can recognise the phone.
  private func registerDeviceChannel() {
    guard let registrar = registrar(forPlugin: "RushdDevice") else { return }
    let channel = FlutterMethodChannel(
      name: "rushd_studio/device", binaryMessenger: registrar.messenger())
    channel.setMethodCallHandler { call, result in
      guard call.method == "name" else {
        result(FlutterMethodNotImplemented)
        return
      }
      result(AppDelegate.modelIdentifier())
    }
  }

  private static func modelIdentifier() -> String {
    if let simulated = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] {
      return simulated
    }
    var info = utsname()
    uname(&info)
    return withUnsafeBytes(of: &info.machine) { bytes in
      String(decoding: bytes.prefix(while: { $0 != 0 }), as: UTF8.self)
    }
  }
}
