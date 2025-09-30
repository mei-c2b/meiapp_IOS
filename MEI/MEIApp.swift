//
//  MEIApp.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI
import GooglePlaces
import UserNotifications
import Stripe

@main
struct MEIApp: App {
    @State var url : String = ""
    // Use AppDelegateAdaptor to bridge the AppDelegate methods
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @Environment(\.scenePhase) private var scenePhase

    @StateObject var appData = AppData()
    @StateObject private var appRootManager = AppRootManager()
    @StateObject var networkMonitor = NetworkMonitor()
    //    @StateObject private var localizationManager = LocalizationManager()
    //    @StateObject private var languageManager = LanguageManager()
//    private let face = FaceFacadee()
    
    init() {
        //actual Google Places API key.
        GMSPlacesClient.provideAPIKey(provideAPIKey)
        // Request permission to show notifications when the app launches
        requestNotificationPermission()
        // Set up notification center delegate for handling notifications
//        UNUserNotificationCenter.current().delegate = NotificationDelegate()
//         Initialize Stripe with your publishable key
        StripeAPI.defaultPublishableKey = ServerURL.constantKey.StripePublishingKey //Constant.StripePublishingKey
    }
    
    var body: some Scene {
        WindowGroup {
//            FaceMainView(face: face)
            Group {
                switch appRootManager.currentRoot {
                case .splash:
                    SplashView()
                case .firstTimeFlow:
                    NavigationStack{
                        SelectAppLanguage()
                    }
                case .authentication:
                    NavigationStack{
                        LoginView()
                    }
                case .dashboard:
                    NavigationStack{
                        DashboardView(selectedTab: appData.selectedTab.rawValue)
                        
                    }
                    .id(appRootManager.refreshID) // forces full reload
                case .showDashboard:
                    NavigationStack{
                        DashboardView(selectedTab: appData.selectedTab.rawValue)
                    }
                    .id(appRootManager.refreshID) // forces full reload
//                case .placedOrderDetails:
//                    NavigationStack{
//                        PlacedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .WindowGroup)
//                    }
//                case .receivedOrderDetails:
//                    NavigationStack{
//                        ReceivedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .WindowGroup)
//                    }
                }
            }
//            .onReceive(NotificationCenter.default.publisher(for: Notification.Name.updateRootViewPlacedOrderDetail)) { notification in
//                if let status = notification.object as? Bool {
//                    print("received updateRootViewPlacedOrderDetail")
////                    appData.notificationType = ""
////                    appData.notificationOrderID = 253
//                    appRootManager.currentRoot = .placedOrderDetails
//                }
//            }
//            .onReceive(NotificationCenter.default.publisher(for: Notification.Name.updateRootViewReceivedOrderDetail)) { notification in
//                if let status = notification.object as? Bool {
//                    print("received updateRootViewReceivedOrderDetail")
////                    appData.notificationType = ""
////                    appData.notificationOrderID = 275
//                    appRootManager.currentRoot = .receivedOrderDetails
//                }
//            }
            .environmentObject(networkMonitor)
            .environmentObject(appRootManager)
            .environmentObject(appData)
            .onOpenURL { url in
                print(url)
                if url.absoluteString.contains("/en/user/"){
                    if Utility().matchesUserShareProfilePattern(url.absoluteString) == true {
                        print("share profile link")
                        openSharedProfile(url: url)
                    } else {
                        print("link not matched")
                    }
                }
            }
            .onContinueUserActivity(url, perform: { userActivity in
                print("continnue activity called")
            })
            
        }
//        WindowGroup {
////            FaceMainView(face: face)
//            Group {
//                switch appRootManager.currentRoot {
//                case .splash:
//                    SplashView()
//                case .firstTimeFlow:
//                    NavigationStack{
//                        SelectAppLanguage()
//                    }
//                case .authentication:
//                    NavigationStack{
//                        LoginView()
//                    }
//                case .dashboard:
//                    NavigationStack{
//                        DashboardView(selectedTab: appData.selectedTab.rawValue)
//                        
//                    }
//                    .id(appRootManager.refreshID) // forces full reload
//                case .showDashboard:
//                    NavigationStack{
//                        DashboardView(selectedTab: appData.selectedTab.rawValue)
//                    }
//                    .id(appRootManager.refreshID) // forces full reload
////                case .placedOrderDetails:
////                    NavigationStack{
////                        PlacedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .WindowGroup)
////                    }
////                case .receivedOrderDetails:
////                    NavigationStack{
////                        ReceivedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .WindowGroup)
////                    }
//                }
//            }
////            .onReceive(NotificationCenter.default.publisher(for: Notification.Name.updateRootViewPlacedOrderDetail)) { notification in
////                if let status = notification.object as? Bool {
////                    print("received updateRootViewPlacedOrderDetail")
//////                    appData.notificationType = ""
//////                    appData.notificationOrderID = 253
////                    appRootManager.currentRoot = .placedOrderDetails
////                }
////            }
////            .onReceive(NotificationCenter.default.publisher(for: Notification.Name.updateRootViewReceivedOrderDetail)) { notification in
////                if let status = notification.object as? Bool {
////                    print("received updateRootViewReceivedOrderDetail")
//////                    appData.notificationType = ""
//////                    appData.notificationOrderID = 275
////                    appRootManager.currentRoot = .receivedOrderDetails
////                }
////            }
//            .environmentObject(networkMonitor)
//            .environmentObject(appRootManager)
//            .environmentObject(appData)
//            .onOpenURL { url in
//                print(url)
//                if url.absoluteString.contains("/en/user/"){
//                    if Utility().matchesUserShareProfilePattern(url.absoluteString) == true {
//                        print("share profile link")
//                        openSharedProfile(url: url)
//                    } else {
//                        print("link not matched")
//                    }
//                }
//            }
//            .onContinueUserActivity(url, perform: { userActivity in
//                print("continnue activity called")
//            })
//            
//        }
        
    }
    
    func requestNotificationPermission() {
          let center = UNUserNotificationCenter.current()
          
          center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
              if granted {
                  print("Permission granted for notifications")
              } else {
                  print("Permission denied for notifications")
              }
          }
      }
    
    private func openSharedProfile(url: URL) {
        if let supplierID: Int = Utility().extractUserID(from: url.absoluteString) {
            switch scenePhase {
            case .background: // background
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                    NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": supplierID, "type": "user/ /info"])
                }
            case .inactive: // inactive
                DispatchQueue.main.asyncAfter(deadline: .now()) {
                    NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": supplierID, "type": "user/ /info"])
                }
            case .active: // foreground
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": supplierID, "type": "user/ /info"])
                }
            default:
                break
            }
        } else {
            print("sender id not found!")
        }
        
    }
}

//class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
//    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
//        // Show notifications even when the app is in the foreground
//        print("willPresent")
//        if #available(iOS 14.0, *) {
//            completionHandler([.banner, .sound])
//        } else {
//            completionHandler([.alert, .sound])
//        }
//    }
//    
//    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {
//        print("didReceive")
//    }
//}
