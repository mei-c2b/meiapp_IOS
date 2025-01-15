//
//  Notifications.swift
//  MEI
//
//  Created by Visions  IOS on 11/10/24.
//

import Foundation

extension Notification.Name {
    static let didReceiveURL = Notification.Name("didReceiveURL")
    static let taskBackToBuyProcess = Notification.Name("taskBackToBuyProcess")
    static let taskBackAccountScreen = Notification.Name("taskBackAccountScreen")
    static let taskOpenLoginView = Notification.Name("taskOpenLoginView")
    static let refreshPlacedOrderDetails = Notification.Name("refreshPlacedOrderDetails")
    static let refreshReceivedOrderDetails = Notification.Name("refreshReceivedOrderDetails")
    static let pushNotificationTapped = Notification.Name("pushNotificationTapped")
    static let taskOpenSharedProfile = Notification.Name("taskOpenSharedProfile")
//    static let updateRootViewPlacedOrderDetail = Notification.Name("updateRootViewPlacedOrderDetail")
//    static let updateRootViewReceivedOrderDetail = Notification.Name("updateRootViewReceivedOrderDetail")
}

enum NotificationType: String {
    case receivedOrder = "received_order"
    case placedOrder = "placed_order"
}
