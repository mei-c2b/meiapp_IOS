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
    
    var body: some View {
//        NavigationStack {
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
    }
       
    }
    
    
}

#Preview {
    DashboardView()
}


extension Notification.Name {
    static let languageChanged = Notification.Name("languageChanged")
}
