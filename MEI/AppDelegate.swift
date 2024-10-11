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

import UIKit

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        // Handle the URL
        print("Received URL: \(url)")
        NotificationCenter.default.post(name: .didReceiveURL, object: url)
        return true
    }
}


