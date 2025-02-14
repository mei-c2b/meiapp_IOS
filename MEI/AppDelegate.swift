////
////  AppDelegate.swift
////  MEI
////
////  Created by Visions  IOS on 01/10/24.
////
//
//import GoogleMaps
//import GooglePlaces
//
//let APIKey = "AIzaSyBFvxU1iHzA1HWiE22TP91oLvPn0ULGzfo"
//
//class AppDelegate: NSObject, UIApplicationDelegate {
//    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
//        GMSServices.provideAPIKey(APIKey)
//        GMSPlacesClient.provideAPIKey(APIKey)
//        return true
//    }
//
//    // MARK: UISceneSession Lifecycle
//
//    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
//      // Called when a new scene session is being created.
//      // Use this method to select a configuration to create the new scene with.
//      return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
//    }
//
//    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
//      // Called when the user discards a scene session.
//      // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
//      // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
//    }
//}

import UserNotifications
import SwiftUI
import StoreKit
import FirebaseCore
import FirebaseMessaging

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    
    func applicationDidFinishLaunching(_ application: UIApplication) {
//          SKPaymentQueue.default().add(IAPManager())
      }

      func applicationWillTerminate(_ application: UIApplication) {
//          SKPaymentQueue.default().remove(IAPManager())
      }
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        application.registerForRemoteNotifications()
        FirebaseApp.configure()
        Messaging.messaging().delegate = self
        UNUserNotificationCenter.current().delegate = self
        
        // If the app was launched via a push notification
               if let notificationResponse = launchOptions?[.remoteNotification] as? [AnyHashable: Any] {
                   // Handle the notification data here
                   if let notificationData = notificationResponse["aps"] as? [String: Any] {
                       print("App launched from terminated state with notification: \(notificationData)")
                       
                       if Prefs.shared.isAccessToken.isEmpty == false {
                           handleNotificationType(notificationResponse,false,true)
                       }
                       
                       // Handle the notification data as needed (e.g., navigate to a specific screen)
                   }
               }
       
        
        // Check if the app was launched via a universal link
                if let url = launchOptions?[.url] as? URL {
                    print("App opened via Universal Link from terminated state: \(url)")
//                    Prefs.shared.isOpenByURL = url.absoluteString
//                    // Handle the universal link URL
//                    if Utility().matchesUserShareProfilePattern(url.absoluteString) == true {
//                        if let supplierID: Int = Utility().extractUserID(from: url.absoluteString) {
//                            Prefs.shared.isTerminatedState = true
//                            Prefs.shared.isShareProfileSupplierID = supplierID
//                        }
//                    }
                } else {
                    print("App launched without a universal link")
                }
        
//        let isFromUrl = ((launchOptions?[UIApplication.LaunchOptionsKey.userActivityDictionary] as? NSDictionary)?[UIApplication.LaunchOptionsKey.userActivityType] as? String == NSUserActivityTypeBrowsingWeb)
//        
//        print("launchOptions is \(launchOptions) and url is \(UIApplication.LaunchOptionsKey.url)")
//        if isFromUrl ==  true {
//            isfromTerminatedState = true
//            Prefs.shared.isTerminatedState = true
//            Prefs.shared.isAccessToken
////            universalLinkUrl = (launchOptions?[UIApplication.LaunchOptionsKey.userActivityDictionary] as? NSDictionary)
//        }
        

//        AppData.shared.didFinishLaunchingWithOptions = true
        return true
    }
    
//    var isfromTerminatedState : Bool = false
//    var universalLinkUrl : String = ""
    
    // This method is called when the app is in the foreground and a notification is received
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
        // Show alert, sound, or badge
//        return [.banner, .sound]
        return [.banner, .list, .sound]
    }
//    func userNotificationCenter(
//        _ center: UNUserNotificationCenter,
//        willPresent notification: UNNotification,
//        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void)
//    {
//        // Update the app interface directly.
//
//        // Show a banner
//        completionHandler(.banner)
//
//    }
    
    // This method is called when the app is opened from a notification tap (foreground or background)
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {
        let userInfo = response.notification.request.content.userInfo
        print("Notification tapped: \(userInfo)")
        if Prefs.shared.isAccessToken.isEmpty == false {
            handleNotificationType(userInfo)
        }
        // Handle the action when the notification is tapped
        if response.notification.request.identifier == "localNotification" {
            // Navigate or perform an action based on this notification
        }
        if let userInfo = response.notification.request.content.userInfo as? [String: Any] {
            if let name = userInfo["name"] as? String, let email = userInfo["email"] as? String {
                print("User tapped the notification!")
                print("Name: \(name), Email: \(email)")
            }
        }
    }

}

extension AppDelegate {
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        if Prefs.shared.isAccessToken.isEmpty == false {
            handleNotificationType(userInfo, true)
        }
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any]) {
        if Prefs.shared.isAccessToken.isEmpty == false {
            handleNotificationType(userInfo)
        }
    }
}


extension AppDelegate: MessagingDelegate {
//    func application(_ application: UIApplication,
//                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
//        application.registerForRemoteNotifications()
//        FirebaseApp.configure()
//        Messaging.messaging().delegate = self
//        UNUserNotificationCenter.current().delegate = self
//
//        return true
//    }
    
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
    }
    
    
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        if let fcm = Messaging.messaging().fcmToken {
            print("fcm", fcm)
            AppData.shared.fcmToken = fcm
        }
    }
    
}

extension AppDelegate {
    
    private func handleNotificationType(_ userInfo: [AnyHashable: Any], _ backgroundFetchResult: Bool = false, _ isTerminated: Bool = false) {
        
        let notificationType = userInfo["type"] as? String
        let orderID = Int(userInfo["order_id"] as? String ?? "")
        let apsInfo = userInfo["aps"] as? [String: Any] ?? [:]
        let badge = apsInfo["badge"] as? Int
        let sound = apsInfo["sound"] as? String
        
//        let notificationType: String? = "received_order"
//        let orderID: Int = 253
        
        let state = UIApplication.shared.applicationState
        
        print("backgroundFetchResult: \(backgroundFetchResult)")
        
        if notificationType != nil {
            switch notificationType! {
            case NotificationType.receivedOrder.rawValue:
                print("receivedOrder")
                
                if isTerminated {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
                        NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                    }
                } else {
                    
                    switch UIApplication.shared.applicationState {
                    case .background:
                        // background
                        //                    AppData().notificationOrderID = orderID
                        //                    AppData().notificationType = notificationType!
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                        }
                    case .inactive:
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                        }
                    case .active:
                        // foreground
                        if backgroundFetchResult {
                            print("test on tapped notification 32e")
                            //                        AppData.shared.notificationOrderID = 253
                            //                        AppData.shared.notificationType = "receivedOrder"
                            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                                NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                            }
                        } else {
                            
                            //                        let timeOut = AppRootManager.shared.currentRoot == .splash ? 3.0 : AppRootManager.shared.currentRoot == .dashboard || AppRootManager.shared.currentRoot == .showDashboard ? 1.0 : 0.5
                            print("test on tapped notification")
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                            }
                            
                        }
                    default:
                        break
                    }
                }
                
            case NotificationType.placedOrder.rawValue:
                //                AppData.shared.notificationType = notificationType!
                print("placedOrder")
                if isTerminated {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
                        NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                    }
                } else {
                    switch UIApplication.shared.applicationState {
                    case .background:
                        // background
                        //                    AppData().notificationOrderID = orderID
                        //                    AppData().notificationType = notificationType!
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                        }
                    case .inactive:
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                        }
                    case .active:
                        // foreground
                        if backgroundFetchResult {
                            if backgroundFetchResult {
                                print("test on tapped notification 32e")
                                //                        AppData.shared.notificationOrderID = 253
                                //                        AppData.shared.notificationType = "receivedOrder"
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                                    NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                                }
                            } else {
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                    NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                                }
                            }
                        } else {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                NotificationCenter.default.post(name: Notification.Name.pushNotificationTapped, object: ["order_id": orderID, "type": notificationType])
                            }
                        }
                    default:
                        break
                    }
                }
            default:
                print("default")
            }
        } else {
            print("Some thing went wrong")
        }
    }
    
}

extension AppDelegate {
    
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        // Handle the universal link when the app is already running
        print("App opened via Universal Link while running: \(url)")
//        if url.absoluteString.contains("verify-email"){
        if url.absoluteString.contains("/en/user/"){
            return true
        } else {
            return false
        }
    }
    
    func application(_ application: UIApplication, handleOpen url: URL) -> Bool {
        print("open url called \(url)")
//        if url.absoluteString.contains("verify-email"){
        if url.absoluteString.contains("/en/user/"){
            return true
        } else {
            return false
        }
    }
    func application(_ application: UIApplication, continue userActivity: NSUserActivity, restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void) -> Bool {
           // Handle the Universal Link
           if userActivity.activityType == NSUserActivityTypeBrowsingWeb,
              let incomingURL = userActivity.webpageURL {
               // Check the URL and handle accordingly
               handleIncomingURL(incomingURL)
           }
           return true
       }
    
    private func handleIncomingURL(_ url: URL) {
        // Example of handling URL
        print("Received Universal Link: \(url.absoluteString)")
        // You could use a custom URL scheme or pass this URL to a view
        // In case of SwiftUI, pass this URL to a ViewModel or environment object
        
    }
    
    private func openSharedProfile() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            switch UIApplication.shared.applicationState {
            case .background: // background
                NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": 0, "type": "share"])
            case .inactive: // inactive
                NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": 0, "type": "share"])
            case .active: // foreground
                NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": 0, "type": "share"])
            default:
                break
            }
        }
    }
}
