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
                        .font(FontMontserrat().regular(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(FontMontserrat().medium(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(FontMontserrat().light(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(FontMontserrat().semiBold(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(FontMontserrat().bold(size:20))
                    Text(LocalizedText.toTheInternet)
                        .font(FontMontserrat().extraBold(size:20))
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
