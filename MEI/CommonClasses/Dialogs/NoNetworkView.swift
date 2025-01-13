//
//  NoNetworkView.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

struct NoNetworkView: View {
    
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
//                Text("We're not connected to the Internet.")
                VStack {
                    Image(.iconNoNetwork)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 85)
                        .padding(.bottom,20)
                    Text(LocalizedText.network_connection_seems_to_be_offline.localized())
                        .font(MeiFontMontserrat.medium(size: 14))
                        .foregroundColor(MeiColor.black)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,20)
                }
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
        }
    }
    
}
