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
                Text("Network connection seems to be offline.")
                    .font(MeiFontMontserrat.regular(size: 14.0))
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
        }
    }
    
}
