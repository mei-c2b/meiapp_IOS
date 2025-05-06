//
//  AppRootManager.swift
//  MEI
//
//  Created by Visions  IOS on 09/08/24.
//

import SwiftUI
import Combine

class AppRootManager: ObservableObject {
    
    static let shared = AppRootManager()
    
    @Published var currentRoot: RootView = .splash
    
    @Published var refreshID = UUID()
    
    enum RootView {
        case splash
        case firstTimeFlow
        case authentication
        case dashboard
        case showDashboard
//        case placedOrderDetails
//        case receivedOrderDetails
    }
    
    func refreshRoot() {
           refreshID = UUID()
       }

}
