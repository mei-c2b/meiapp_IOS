//
//  MEIApp.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

@main
struct MEIApp: App {
    @StateObject private var appRootManager = AppRootManager()
    @StateObject var networkMonitor = NetworkMonitor()
//    @StateObject private var localizationManager = LocalizationManager()
//    @StateObject private var languageManager = LanguageManager()
    
    var body: some Scene {
//        WindowGroup {
//            SplashView()
//                .environmentObject(LocalizationManager.shared) // Making the object available in SwiftUI's environment for all child views
//                .environmentObject(networkMonitor)
////                .environmentObject(languageManager)
//        }
        WindowGroup {
                   Group {
                       switch appRootManager.currentRoot {
                       case .splash:
                           SplashView()
//                               .environmentObject(localizationManager) // Making the object available in SwiftUI's environment for all child views
                               .environmentObject(networkMonitor)
                           
                       case .authentication:
                           LoginView()
//                               .environmentObject(localizationManager)
                               .environmentObject(networkMonitor)
                       case .home:
                           DashboardView()
//                               .environmentObject(localizationManager)
                               .environmentObject(networkMonitor)
                               .environmentObject(appRootManager)
                       }
                   }
                   .environmentObject(appRootManager)
               }
    }
}

