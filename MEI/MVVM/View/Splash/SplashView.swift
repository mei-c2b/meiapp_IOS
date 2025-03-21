//
//  SplashView.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct SplashView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    
//    @State private var isActiveSelectAppLanguage : Bool = false
//    @State private var isActiveHomeView : Bool = false
//    @State private var isActiveLoginView : Bool = false
//    @State private var isActiveOnboardingView : Bool = false
    @State private var showContentView = true
    
    var body: some View {
        if #available(iOS 16.0, *) {
            NavigationStack {
                mainView
//                    .navigationDestination(isPresented: $isActiveSelectAppLanguage) {
//                        SelectAppLanguage()
//                    }
//                    .navigationDestination(isPresented: $isActiveHomeView) {
//                        DashboardView()
//                    }
//                    .navigationDestination(isPresented: $isActiveLoginView) {
//                        LoginView()
//                    }
//                    .navigationDestination(isPresented: $isActiveOnboardingView) {
//                        OnboardingView()
//                    }
            }
        } else {
            NavigationView {
//                NavigationLink(destination: SelectAppLanguage(), isActive: $isActiveSelectAppLanguage){
//                    EmptyView()
//                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveHomeView){
//                    EmptyView()
//                }
//                NavigationLink(destination: LoginView(), isActive: $isActiveLoginView){
//                    EmptyView()
//                }
//                NavigationLink(destination: OnboardingView(), isActive: $isActiveOnboardingView){
//                    EmptyView()
//                }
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
//                    .clipShape(RoundedRectangle(cornerRadius: 25))
                    .padding()
                    .frame(width: 200, height: 200)
            }
            .onAppear {
                setRootView()
//                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
//                    if (Prefs.shared.isAccessToken.isEmpty == true) {
//                        if (Prefs.shared.isLanguageScreen == false) {
//                            isActiveSelectAppLanguage = true
//                        } else if (Prefs.shared.isOnboardingScreen == false) {
//                            isActiveOnboardingView = true
//                        } else {
//                            isActiveLoginView = true
//                        }
//                    } else {
//                        isActiveHomeView = true
//                    }
//                }
            }
        }
        .onOpenURL { url in
            if Utility().matchesUserShareProfilePattern(url.absoluteString) == true {
                if let supplierID: Int = Utility().extractUserID(from: url.absoluteString) {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                        NotificationCenter.default.post(name: Notification.Name.taskOpenSharedProfile, object: ["supplier_id": supplierID, "type": "user/ /info"])
                    }
                }
            }
        }
    }
    
    
    func setRootView() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            if (Prefs.shared.isAccessToken.isEmpty == true) {
                if (Prefs.shared.isLanguageScreen == false) {
                    appRootManager.currentRoot = .firstTimeFlow
                } else if (Prefs.shared.isOnboardingScreen == false) {
                    appRootManager.currentRoot = .firstTimeFlow
                } else {
                    appRootManager.currentRoot = .authentication
                }
            } else {
                appRootManager.currentRoot = .dashboard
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
