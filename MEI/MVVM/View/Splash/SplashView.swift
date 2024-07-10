//
//  SplashView.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct SplashView: View {
    @State private var isActiveSelectAppLanguage : Bool = false
    var body: some View {
        NavigationStack {
            NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
                EmptyView()
            }
//            NavigationLink(destination: SelectAppLanguage()) {
//                EmptyView()
//            }
            ZStack {
                Image(.splashBg)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .clipShape(RoundedRectangle(cornerRadius: 0))
                    .padding(0)
                Image(.splashAppicon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 25))
                    .padding()
                    .frame(width: 200, height: 200)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    isActiveSelectAppLanguage = true
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
