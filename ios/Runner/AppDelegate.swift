import Flutter
import UIKit
import FirebaseCore

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  // Declare secureWindow as an optional UIWindow
  var secureWindow: UIWindow?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Initialize Firebase
    FirebaseApp.configure()

    // Register Flutter plugins
    GeneratedPluginRegistrant.register(with: self)

    // Set up the MethodChannel for screenshot restriction
    let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
    let screenshotChannel = FlutterMethodChannel(name: "com.inloveandmercy.screenshot",
                                                 binaryMessenger: controller.binaryMessenger)

    screenshotChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
      switch call.method {
      case "disableScreenshotRestriction":
        self.disableScreenshotRestriction()
        result(nil)
      case "enableScreenshotRestriction":
        self.enableScreenshotRestriction()
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // Method to disable screenshot and screen recording
  func disableScreenshotRestriction() {
    if let mainWindow = window {
      secureWindow = UIWindow(frame: mainWindow.frame)
      secureWindow?.rootViewController = UIViewController()
      secureWindow?.windowLevel = UIWindow.Level.alert + 1
      secureWindow?.backgroundColor = UIColor.black  // Fixed UIColor reference
      secureWindow?.makeKeyAndVisible()
      print("Screenshot restriction enabled.")
    }
  }

  // Method to enable screenshot and screen recording
  func enableScreenshotRestriction() {
    secureWindow?.isHidden = true
    secureWindow = nil
    print("Screenshot restriction disabled.")
  }
}
