//
//  MainView.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI

struct MainView: View {
    
    @State private var selectedTab = 1
    @State var networkMonitor = NetworkMonitor()
    
    var body: some View {
      
        NavigationStack {
        ZStack {
            GeometryReader { geometryReader in
                TabView(selection: $selectedTab) {
                    DashboardView()
                        .tag(0)
                        .tabItem {
                            VStack {
                                Image(.iconHome)
                                    .renderingMode(.template)
                                Text(LocalizedText.home)
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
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
                        }
                    //                    .foregroundColor(selectedTab == 1 ? MeiColor.red : MeiColor.gray)
                    Text(LocalizedText.chats)
                        .tag(2)
                        .tabItem {
                            VStack {
                                Image(.iconChat).renderingMode(.template)
                                Text(LocalizedText.chats)
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                        }
                    //                    .foregroundColor(selectedTab == 3 ? MeiColor.red : MeiColor.gray)
                    Text(LocalizedText.placed_orders)
                        .tag(3)
                        .tabItem {
                            VStack {
                                Image(.iconPlaceOrder).renderingMode(.template)
                                Text(LocalizedText.placed_orders)
                                    .lineLimit(1)
                                    .frame(alignment: .center)
                            }
                        }
                    //                    .foregroundColor(selectedTab == 2 ? MeiColor.red : MeiColor.gray)
                    
                    Text(LocalizedText.account)
                        .onTapGesture {
//                            Prefs.shared.isDeviceToken = ""
                        }
                        .tag(4)
                        .tabItem {
                            VStack {
                                Image(.iconTabUser).renderingMode(.template)
                                Text(LocalizedText.account)
                                    .frame(alignment: .center)
                            }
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
    MainView()
}
