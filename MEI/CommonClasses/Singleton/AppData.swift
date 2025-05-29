//
//  AppData.swift
//  MEI
//
//  Created by Visions  IOS on 09/12/24.
//

import SwiftUI

enum SelectedTab: Int {
    case home = 0
    case receviedOrders = 1
    case chats = 2
    case placedOrders = 3
    case account = 4
}

final class AppData: ObservableObject {
    
    static let shared = AppData()
    
//    private init() {}
    
    @Published var unAuthorizedUser: Bool = false
    @Published var fcmToken: String = ""
    @Published var notificationType: String = ""
    @Published var currentScreen: ViewIdentifier = .None
    @Published var notificationOrderID: Int?
    @Published var selectedTab: SelectedTab = .home
//    @Published var taskOpenSharedProfileSupplierID: Int?
}
