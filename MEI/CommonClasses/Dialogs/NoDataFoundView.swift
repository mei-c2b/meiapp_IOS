//
//  NoDataFoundView.swift
//  MEI
//
//  Created by Visions  IOS on 12/07/24.
//

import SwiftUI

struct NoDataFoundView: View {
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
                Text("No data found")
                    .font(MeiFontMontserrat.regular(size: 14.0))
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
        }
    }
}

#Preview {
    NoDataFoundView()
}
