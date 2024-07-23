//
//  DashboardView.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI

struct DashboardView: View {
    
    @State private var selectedTab = 4
    @State var networkMonitor = NetworkMonitor()
    
    var body: some View {
        NavigationStack {
        ZStack {
            GeometryReader { geometryReader in
                TabView(selection: $selectedTab) {
                    HomeView()
                        .tag(0)
                        .tabItem {
                            VStack {
                                Image(.iconHome)
                                    .renderingMode(.template)
                                Text(LocalizedText.home)
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                            .background(.orange)
                        }
                    //                    .foregroundColor(selectedTab == 0 ? MeiColor.red : MeiColor.gray)
                    
                    ReceivedOrdersView()
                        .tag(1)
                        .tabItem {
                            VStack {
                                Image(.iconReceivedOrder).renderingMode(.template)
                                Text(LocalizedText.received_orders)
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                            .background(.green)
                        }
                    //                    .foregroundColor(selectedTab == 1 ? MeiColor.red : MeiColor.gray)
                    ChatListView()
                        .tag(2)
                        .tabItem {
                            VStack {
                                Image(.iconChat).renderingMode(.template)
                                Text(LocalizedText.chats)
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                            .background(.pink)
                        }
                    //                    .foregroundColor(selectedTab == 3 ? MeiColor.red : MeiColor.gray)
                    PlacedOrdersView()
                        .tag(3)
                        .tabItem {
                            VStack {
                                Image(.iconPlaceOrder).renderingMode(.template)
                                Text(LocalizedText.placed_orders)
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                            .background(.cyan)
                        }
                    //                    .foregroundColor(selectedTab == 2 ? MeiColor.red : MeiColor.gray)
                    
                    AccountView()
                        .tag(4)
                        .tabItem {
                            VStack {
                                Image(.iconTabUser).renderingMode(.template)
                                Text(LocalizedText.account)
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
        }
    }
        .navigationBarHidden(true)
    }
}

#Preview {
    DashboardView()
}
