//
//  MEIApp.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI
import GooglePlaces

@main
struct MEIApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var appRootManager = AppRootManager()
    @StateObject var networkMonitor = NetworkMonitor()
    //    @StateObject private var localizationManager = LocalizationManager()
    //    @StateObject private var languageManager = LanguageManager()
    
    init() {
        //actual Google Places API key.
        GMSPlacesClient.provideAPIKey(provideAPIKey)
    }
    
    var body: some Scene {
        WindowGroup {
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
                        DashboardView()
                    }
                case .showDashboard:
                    NavigationStack{
                        DashboardView()
                    }
                }
            }
            .environmentObject(networkMonitor)
            .environmentObject(appRootManager)
        }
    }
}

