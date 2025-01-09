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
                Text(LocalizedText.no_data_found.localized())
                    .font(MeiFontMontserrat.medium(size: 14))
                    .foregroundColor(MeiColor.black)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal,20)
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
        }
    }
}

#Preview {
    NoDataFoundView()
}
