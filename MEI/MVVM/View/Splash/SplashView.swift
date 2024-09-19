//
//  SplashView.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct SplashView: View {
    @State private var isActiveSelectAppLanguage : Bool = false
    @State private var isActiveHomeView : Bool = false
    @State private var showContentView = true
    
    var body: some View {
        if #available(iOS 16.0, *) {
            NavigationStack {
                mainView
                    .navigationDestination(isPresented: $isActiveSelectAppLanguage) {
                        SelectAppLanguage()
                    }
                    .navigationDestination(isPresented: $isActiveHomeView) {
                        DashboardView()
                    }
            }
        } else {
            NavigationView {
                NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
                    EmptyView()
                }
                NavigationLink(destination: DashboardView(), isActive: $isActiveHomeView){
                    EmptyView()
                }
                mainView
            }
        }
    }
    
    var mainView: some View {
        VStack {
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
                    if (Prefs.shared.isDeviceToken.isEmpty == true) {
                        isActiveSelectAppLanguage = true
                    } else {
                        isActiveHomeView = true
                    }
                }
            }
        }
    }
    
    
//    var body: some View {
//        if showContentView {
//            NavigationStack {
//                NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
//                    EmptyView()
//                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveHomeView){
//                    EmptyView()
//                }
//                ZStack {
//                    Image(.splashBg)
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .clipShape(RoundedRectangle(cornerRadius: 0))
//                        .padding(0)
//                    Image(.splashAppicon)
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .clipShape(RoundedRectangle(cornerRadius: 25))
//                        .padding()
//                        .frame(width: 200, height: 200)
//                }
//                .onAppear {
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                        if (Prefs.shared.isDeviceToken.isEmpty == true) {
//                            isActiveSelectAppLanguage = true
//                        } else {
//                            isActiveHomeView = true
//                        }
//                    }
//                }
//                .onReceive(NotificationCenter.default.publisher(for: .languageChanged)) { _ in
//                           // Refresh the UI when the language changes
//                           // SwiftUI will automatically update the view when the observed object changes
//                    print("languageChanged true")
////                    showContentView.toggle()
//                       }
//            }
//        } else {
//            NavigationStack {
//                NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
//                    EmptyView()
//                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveHomeView){
//                    EmptyView()
//                }
//                ZStack {
//                    Image(.splashBg)
//                        .resizable()
//                        .aspectRatio(contentMode: .fill)
//                        .clipShape(RoundedRectangle(cornerRadius: 0))
//                        .padding(0)
//                    Image(.splashAppicon)
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .clipShape(RoundedRectangle(cornerRadius: 25))
//                        .padding()
//                        .frame(width: 200, height: 200)
//                }
//                .onAppear {
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                        if (Prefs.shared.isDeviceToken.isEmpty == true) {
//                            isActiveSelectAppLanguage = true
//                        } else {
//                            isActiveHomeView = true
//                        }
//                    }
//                }
//                .onReceive(NotificationCenter.default.publisher(for: .languageChanged)) { _ in
//                           // Refresh the UI when the language changes
//                           // SwiftUI will automatically update the view when the observed object changes
//                    print("languageChanged true")
////                    showContentView.toggle()
//                       }
//            }
//        }
//    }
}

#Preview {
    SplashView()
}
