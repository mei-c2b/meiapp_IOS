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
    
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        // Handle the URL
        print("Received URL: \(url)")
//        NotificationCenter.default.post(name: .didReceiveURL, object: url)
        return true
    }
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        application.registerForRemoteNotifications()
        FirebaseApp.configure()
        Messaging.messaging().delegate = self
        UNUserNotificationCenter.current().delegate = self
        return true
    }
    
//    // This method is called when the app is in the foreground and a notification is received
//    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
//        // Show alert, sound, or badge
//        return [.banner, .sound]
//    }
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void)
    {
        // Update the app interface directly.
        
        // Show a banner
        completionHandler(.banner)

    }
    
    // This method is called when the app is opened from a notification tap (foreground or background)
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {
        let userInfo = response.notification.request.content.userInfo
        print("Notification tapped: \(userInfo)")
        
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
        
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any]) {
        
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
