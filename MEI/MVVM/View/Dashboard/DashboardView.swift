//
//  DashboardView.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI

struct DashboardView: View {
    
    @State var selectedTab = 0
//    @State var networkMonitor = NetworkMonitor()
    @EnvironmentObject var appData: AppData
    var body: some View {
//        NavigationStack {
        ZStack {
//            if appData.notificationOrderID != nil {
//                if appData.notificationType == NotificationType.receivedOrder.rawValue {
//                    ReceivedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .DashboardView)
//                } else if appData.notificationType == NotificationType.placedOrder.rawValue {
//                    PlacedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .DashboardView)
//                }
//            } else {
                GeometryReader { geometryReader in
                    TabView(selection: $selectedTab) {
                        HomeView()
                            .tag(0)
                            .tabItem {
                                VStack(alignment: .center) {
                                    Image(.iconHome)
                                        .renderingMode(.template)
                                    Text(LocalizedText.home.localized().prefix(15))
                                        .lineLimit(1)
                                        .frame(alignment: .center)
                                }
                                .background(.orange)
                            }
                        //                    .foregroundColor(selectedTab == 0 ? MeiColor.red : MeiColor.gray)
                            .onAppear {
                                UIApplication.shared.setStatusBarStyle(.darkContent, animated: false)
                            }
                        ReceivedOrdersView()
                            .tag(1)
                            .tabItem {
                                VStack(alignment: .center) {
                                    Image(.iconReceivedOrder).renderingMode(.template)
                                    Text(LocalizedText.received_orders.localized().prefix(15))
                                        .lineLimit(1)
                                        .frame(alignment: .center)
                                }
                                .background(.green)
                            }
                            .onAppear {
                                UIApplication.shared.setStatusBarStyle(.darkContent, animated: false)
                            }
                        //                    .foregroundColor(selectedTab == 1 ? MeiColor.red : MeiColor.gray)
                        ChatListView()
                            .tag(2)
                            .tabItem {
                                VStack(alignment: .center) {
                                    Image(.iconChat).renderingMode(.template)
                                    Text(LocalizedText.chats.localized().prefix(15))
                                        .lineLimit(1)
                                        .frame(alignment: .center)
                                }
                                .background(.pink)
                            }
                        //                    .foregroundColor(selectedTab == 3 ? MeiColor.red : MeiColor.gray)
                        PlacedOrdersView()
                            .tag(3)
                            .tabItem {
                                VStack(alignment: .center) {
                                    Image(.iconPlaceOrder).renderingMode(.template)
                                    Text(LocalizedText.placed_orders.localized().prefix(15))
                                        .lineLimit(1)
                                        .frame(alignment: .center)
                                }
                                .background(.cyan)
                            }
                        //                    .foregroundColor(selectedTab == 2 ? MeiColor.red : MeiColor.gray)
                        
                        AccountView()
                            .tag(4)
                            .tabItem {
                                VStack(alignment: .center) {
                                    Image(.iconTabUser).renderingMode(.template)
                                    Text(LocalizedText.account.localized().prefix(15))
                                        .frame(alignment: .center)
                                }
                                .background(.yellow)
                            }
                        //                    .foregroundColor(selectedTab == 4 ? MeiColor.red : MeiColor.gray)
                    }
                    .onReceive(NotificationCenter.default.publisher(for: Notification.Name.pushNotificationTapped)) { notification in
                        if let userInfo = notification.object as? [String: Any] {
                            print("received pushNotificationTapped")
                            
                            guard let orderID = userInfo["order_id"] as? Int, let notificationType =  userInfo["type"] as? String, notificationType.isEmpty == false else {
                                return
                            }
                            
                            let topViewController =  UIApplication.shared.windowsTopViewController()
                            
                            switch notificationType {
                            case NotificationType.receivedOrder.rawValue:
                                print("receivedOrder")
//                                topViewController?.view.openNewView(destination:
//                                ReceivedOrderDetailsView(orderID: .constant(orderID), comingFrom: .DashboardView))
                                if appData.currentScreen == .ReceivedOrderDetailsView {
                                    NotificationCenter.default.post(name: Notification.Name.refreshReceivedOrderDetails, object: ["order_id": orderID])
                                } else {
                                    topViewController?.view.openNewView(destination:
                                                                            NavigationStack{ ReceivedOrderDetailsView(orderID: .constant(orderID), comingFrom: .DashboardView) })
                                }
                            case NotificationType.placedOrder.rawValue:
                                print("placedOrder")
//                                topViewController?.view.openNewView(destination:  PlacedOrderDetailsView(orderID: .constant(orderID), comingFrom: .DashboardView))
                                if appData.currentScreen == .PlacedOrderDetailsView {
                                    NotificationCenter.default.post(name: Notification.Name.refreshReceivedOrderDetails, object: ["order_id": orderID])
                                } else {
                                    topViewController?.view.openNewView(destination: NavigationStack{ PlacedOrderDetailsView(orderID: .constant(orderID), comingFrom: .DashboardView) })
                                }
                            default:
                                print("default: notificationType not matched!")
                            }
                                                        
                        }
                    }
                    .onReceive(NotificationCenter.default.publisher(for: Notification.Name.taskOpenSharedProfile)) { notification in
                        if let userInfo = notification.object as? [String: Any] {
                            debugPrint("taskOpenSharedProfile")
                            
                            guard let supplierID = userInfo["supplier_id"] as? Int, let notificationType =  userInfo["type"] as? String, notificationType.isEmpty == false else {
                                return
                            }
                            
                            let topViewController =  UIApplication.shared.windowsTopViewController()
                            topViewController?.view.openNewView(destination: NavigationStack {SupplierDetailsView(supplierID: .constant(supplierID))})
                                                        
                        }
                    }
                    .accentColor(MeiColor.red)
                    .onAppear() {
                        
                        let appearance = UITabBarAppearance()
                        //                appearance.shadowColor = .white
                        //                appearance.shadowImage = UIImage(named: "tab-shadow")?.withRenderingMode(.alwaysTemplate)
                        appearance.backgroundColor = UIColor.white
                        
                        UITabBar.appearance().scrollEdgeAppearance = appearance
                        
                    }
                  
                }
                .navigationBarHidden(true)
                //        }
//            }
//            
//            if appData.notificationType == NotificationType.receivedOrder.rawValue {
//                
//                ReceivedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .DashboardView)
//            } else if appData.notificationType == NotificationType.placedOrder.rawValue {
//               
//               PlacedOrderDetailsView(orderID: .constant(appData.notificationOrderID!), comingFrom: .DashboardView)
//               
//            }
          
    }
//        .onOpenURL { url in
//            if Utility().matchesUserShareProfilePattern(url.absoluteString) == true {
//                if let supplierID: Int = Utility().extractUserID(from: url.absoluteString) {
//                    let topViewController =  UIApplication.shared.windowsTopViewController()
//                    topViewController?.view.openNewView(destination: SupplierDetailsView(supplierID: .constant(supplierID)))
//                }
//            }
//        }
       
    }
    
    
}

//#Preview {
//    DashboardView()
//}


extension Notification.Name {
    static let languageChanged = Notification.Name("languageChanged")
}


struct DashboardViewTest: View {
    
    @State var selectedTab = 0

    var body: some View {
        ZStack {
            GeometryReader { geometryReader in
                TabView(selection: $selectedTab) {
                    HomeView()
                        .tag(0)
                        .tabItem {
                            VStack(alignment: .center) {
                                Image(.iconHome)
                                    .renderingMode(.template)
                                Text(LocalizedText.home.localized().prefix(15))
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                            .background(.orange)
                        }
                    PlacedOrdersView()
                        .tag(3)
                        .tabItem {
                            VStack(alignment: .center) {
                                Image(.iconPlaceOrder).renderingMode(.template)
                                Text(LocalizedText.placed_orders.localized().prefix(15))
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                            .background(.cyan)
                        }
                }
            }
            .navigationBarHidden(true)
            
        }
        
    }
    
    
}

