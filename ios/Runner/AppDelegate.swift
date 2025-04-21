import Flutter
import UIKit
import UserNotifications
import FirebaseCore
import FirebaseMessaging
import Firebase
import CallKit
import PushKit
func isRegionChina() -> Bool {
    return Locale.current.regionCode == "CN"
}

@main
@objc class AppDelegate: FlutterAppDelegate {

    var secureWindow: UIWindow?
    var callKitProvider: CXProvider?
    var pushRegistry: PKPushRegistry!

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        // Initialize Firebase
        FirebaseApp.configure()
         Messaging.messaging().isAutoInitEnabled = false  // ✅ Moved inside the function


        // Register for push notifications
        requestPushNotificationPermission()

        // Register Flutter plugins
        GeneratedPluginRegistrant.register(with: self)

        // Set up CallKit
        if !isRegionChina() {
            setupCallKit()
        } else {
            print("CallKit is disabled in China")
        }

        // Set up PushKit for VoIP calls
       if !isRegionChina() {
           setupPushKit()
       } else {
           print("PushKit is disabled in China")
       }


        // Set UNUserNotificationCenter delegate
        UNUserNotificationCenter.current().delegate = self

        // Set Firebase Messaging delegate
        Messaging.messaging().delegate = self

        // Set up the MethodChannel for screenshot restriction
        if let controller = window?.rootViewController as? FlutterViewController {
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
        }

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // Request push notification permission for iOS
    func requestPushNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                print("Push notification permission granted")
            } else {
                print("Push notification permission denied: \(error?.localizedDescription ?? "unknown error")")
            }
        }
        // Register for remote notifications
        UIApplication.shared.registerForRemoteNotifications()
    }

    // Handle device token registration
    override func application(_ application: UIApplication,
                              didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        // Pass the device token to Firebase Messaging
        Messaging.messaging().apnsToken = deviceToken
        print("APNs device token: \(deviceToken.map { String(format: "%02.2hhx", $0) }.joined())")
    }

    // Handle foreground notifications (prevents duplicate notifications)
    override func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        print("Notification received in foreground: \(notification.request.content.userInfo)")

        // Prevent duplicate notifications by ensuring the sound field is correctly handled
        if let aps = notification.request.content.userInfo["aps"] as? [String: AnyObject],
           let sound = aps["sound"] as? String {
            print("Sound: \(sound)")  // Log sound field if available
        } else {
            print("No sound field in the notification payload.")
        }

        // Show notification while preventing duplicates
        completionHandler([.alert, .badge, .sound])
    }

    // Handle background or terminated notifications
    override func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        print("User tapped on notification: \(response.notification.request.content.body)")

        if let appDelegate = UIApplication.shared.delegate as? AppDelegate,
           let rootViewController = appDelegate.window?.rootViewController as? FlutterViewController {
            let channel = FlutterMethodChannel(name: "com.example.app/notification", binaryMessenger: rootViewController.binaryMessenger)
            // Send a message to Flutter to handle the navigation
            channel.invokeMethod("navigateToNotificationScreen", arguments: response.notification.request.content.body)
        }

        completionHandler()
    }

    // MARK: - CallKit & PushKit Setup

    func setupCallKit() {
        let configuration = CXProviderConfiguration(localizedName: "InLoveAndMercy")
        configuration.supportsVideo = true
        configuration.maximumCallGroups = 1
        configuration.maximumCallsPerCallGroup = 1
        configuration.supportedHandleTypes = [.generic]

        callKitProvider = CXProvider(configuration: configuration)
        callKitProvider?.setDelegate(self, queue: nil)
    }

    func setupPushKit() {
        pushRegistry = PKPushRegistry(queue: DispatchQueue.main)
        pushRegistry.delegate = self
        pushRegistry.desiredPushTypes = [.voIP]
    }

    // MARK: - Screenshot Restriction Methods

    // Method to disable screenshot and screen recording
    private func disableScreenshotRestriction() {
        if let mainWindow = window {
            secureWindow = UIWindow(frame: mainWindow.frame)
            secureWindow?.rootViewController = UIViewController()
            secureWindow?.windowLevel = UIWindow.Level.alert + 1
            secureWindow?.backgroundColor = UIColor.black
            secureWindow?.makeKeyAndVisible()
            print("Screenshot restriction enabled.")
        }
    }

    // Method to enable screenshot and screen recording
    private func enableScreenshotRestriction() {
        secureWindow?.isHidden = true
        secureWindow = nil
        print("Screenshot restriction disabled.")
    }
}

// Extend AppDelegate to conform to MessagingDelegate
extension AppDelegate: MessagingDelegate {
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        print("Firebase registration token: \(fcmToken ?? "None")")
        // Save or send the token to your server as needed
    }
}

// Extend AppDelegate to conform to PKPushRegistryDelegate for VoIP push notifications
extension AppDelegate: PKPushRegistryDelegate {
    func pushRegistry(_ registry: PKPushRegistry, didUpdate pushCredentials: PKPushCredentials, for type: PKPushType) {
        let token = pushCredentials.token.map { String(format: "%02.2hhx", $0) }.joined()
        print("VoIP push token: \(token)")
        // Send this token to your server if needed
    }

    func pushRegistry(_ registry: PKPushRegistry, didInvalidatePushTokenFor type: PKPushType) {
        print("VoIP push token invalidated")
    }

    func pushRegistry(_ registry: PKPushRegistry, didReceiveIncomingPushWith payload: PKPushPayload, for type: PKPushType) {
        let callUUID = UUID()
        let callUpdate = CXCallUpdate()
        callUpdate.remoteHandle = CXHandle(type: .generic, value: "Incoming Video Call")

        callKitProvider?.reportNewIncomingCall(with: callUUID, update: callUpdate) { error in
            if let error = error {
                print("Error reporting call: \(error.localizedDescription)")
            }
        }
    }
}

// Extend AppDelegate to conform to CXProviderDelegate for CallKit
extension AppDelegate: CXProviderDelegate {
    func providerDidReset(_ provider: CXProvider) {
        print("CallKit provider did reset")
    }
}


// import Flutter
// import UIKit
// import FirebaseCore
//
// @UIApplicationMain
// @objc class AppDelegate: FlutterAppDelegate {
//   // Declare secureWindow as an optional UIWindow
//   var secureWindow: UIWindow?
//
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
//     // Initialize Firebase
//     FirebaseApp.configure()
//
//     // Register Flutter plugins
//     GeneratedPluginRegistrant.register(with: self)
//
//     // Set up the MethodChannel for screenshot restriction
//     let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
//     let screenshotChannel = FlutterMethodChannel(name: "com.inloveandmercy.screenshot",
//                                                  binaryMessenger: controller.binaryMessenger)
//
//     screenshotChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
//       switch call.method {
//       case "disableScreenshotRestriction":
//         self.disableScreenshotRestriction()
//         result(nil)
//       case "enableScreenshotRestriction":
//         self.enableScreenshotRestriction()
//         result(nil)
//       default:
//         result(FlutterMethodNotImplemented)
//       }
//     }
//
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }
//
//   // Method to disable screenshot and screen recording
//   func disableScreenshotRestriction() {
//     if let mainWindow = window {
//       secureWindow = UIWindow(frame: mainWindow.frame)
//       secureWindow?.rootViewController = UIViewController()
//       secureWindow?.windowLevel = UIWindow.Level.alert + 1
//       secureWindow?.backgroundColor = UIColor.black  // Fixed UIColor reference
//       secureWindow?.makeKeyAndVisible()
//       print("Screenshot restriction enabled.")
//     }
//   }
//
//   // Method to enable screenshot and screen recording
//   func enableScreenshotRestriction() {
//     secureWindow?.isHidden = true
//     secureWindow = nil
//     print("Screenshot restriction disabled.")
//   }
// }
