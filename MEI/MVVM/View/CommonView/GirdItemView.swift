//
//  GirdItemView.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct GirdItemView: View {
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(.white)
                .shadow(color: MeiColor.shadow,radius: 6.0, x: 0, y: 0)
            VStack{
                Image(.splashAppicon)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .clipShape(Circle())
                    .padding(0)
                    .frame(width: 64, height: 64)
                Text(LocalizedText.english.localized())
                    .font(MeiFontMontserrat.regular())
                    .multilineTextAlignment(.center)
            }
        }
        .navigationBarBackButtonHidden(false)
    }
    
}

#Preview {
    GirdItemView()
}

struct GirdItemView2: View {
    private let baseColor: Color = .init(red: 232/255, green: 232/255, blue: 232/255)
      
      private let shadowColor: Color = .init(red: 197/255, green: 197/255, blue: 197/255)
    var body: some View {
        VStack{
            RoundedRectangle(cornerRadius: 10)
                      .fill(baseColor.gradient.shadow(.drop(color: shadowColor, radius: 1, x: 0, y: 0)))
                      .frame(width: 150, height: 150)
        }
    }
}

#Preview {
    GirdItemView2()
}
