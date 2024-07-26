//
//  MEIApp.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

@main
struct MEIApp: App {
    @StateObject var networkMonitor = NetworkMonitor()
    var body: some Scene {
        WindowGroup {
//            ServiceSupplierFilterView()
            SplashView()
                .environmentObject(networkMonitor)
        }
    }
}
