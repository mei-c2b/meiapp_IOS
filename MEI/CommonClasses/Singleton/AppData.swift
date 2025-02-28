//
//  AppData.swift
//  MEI
//
//  Created by Visions  IOS on 09/12/24.
//

import SwiftUI

final class AppData: ObservableObject {
    
    static let shared = AppData()
    
//    private init() {}
    
    @Published var unAuthorizedUser: Bool = false
    @Published var fcmToken: String = ""
    @Published var notificationType: String = ""
    @Published var currentScreen: ViewIdentifier = .None
    @Published var notificationOrderID: Int?
//    @Published var taskOpenSharedProfileSupplierID: Int?
}
