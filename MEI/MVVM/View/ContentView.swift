//
//  ContentView.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var networkMonitor: NetworkMonitor
  
    var body: some View {
        NavigationView {
            if networkMonitor.isConnected {
                VStack {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Text(LocalizedText.notification)
                    Text(LocalizedText.toTheInternet)
                        .font(MeiFontMontserrat.regular(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(MeiFontMontserrat.medium(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(MeiFontMontserrat.light(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(MeiFontMontserrat.semiBold(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(MeiFontMontserrat.bold(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(MeiFontMontserrat.extraBold(size:20))
                        .background(MeiColor.lightPink)
                }
                .padding()
            } else {
                NoNetworkView()
            }
        }
    }
}

#Preview {
    ContentView()
}
