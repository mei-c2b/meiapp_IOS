//
//  GuestSettingView.swift
//  MEI
//
//  Created by Visions  IOS on 19/03/25.
//

import SwiftUI

struct GuestSettingView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject private var viewModel = SettingsViewModel()
    @State private var isActiveChangeLanguageView: Bool = false
    @State private var isActiveOpenLinkView: Bool = false
    @State private var urlString: String = ""
    @State var openLinkViewTitle = "OpenLink Title"
   
    //MARK: View
    var body: some View {
        if #available(iOS 16.0, *) {
            main
                .navigationDestination(isPresented: $isActiveChangeLanguageView) {
                    SelectAppLanguage(isComingFrom: .GuestSettingView)
                }
                .navigationDestination(isPresented: $isActiveOpenLinkView) {
                    OpenLinkView(titleString: openLinkViewTitle, urlString: $urlString)
                }
        } else {
            NavigationLink(destination: SelectAppLanguage(isComingFrom: .SettingsView), isActive: $isActiveChangeLanguageView) {
                EmptyView()
            }
            NavigationLink(destination: OpenLinkView(titleString: openLinkViewTitle, urlString: $urlString), isActive:$isActiveOpenLinkView) {
                EmptyView()
            }
            main
        }
    }
    
    private var main: some View {
        ZStack{
            VStack {
                settingsHeader
                settingsSubHeader
                settingList
            }
            .onAppear {
                viewModel.fetchGuestSettings()
                self.enableLightStatusBar(viewName: .GuestSettingView)
            }
            .navigationBarHidden(true)
        }
    }
    
    var settingsHeader: some View {
        HStack(spacing:0.0) {
            Button {
                actionBackButton()
            } label: {
                Image(.iconBack)
                    .frame(width: 20,height: 20)
            }
            Spacer()
            Text(LocalizedText.settings.localized())
                .font(MeiFontMontserrat.bold(size: 15))
                .foregroundColor(MeiColor.black)
                .padding(.leading, 20)
                .padding(.trailing,40)
            Spacer()
        }
        .padding(.all,20)
    }
    
    var settingsSubHeader: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14.0) {
                AsyncImage(url: URL(string: ServerURL.imageUrl+Prefs.shared.isProfileImage)) { phase in
                    switch phase {
                    case .failure:
                        Image(.placeholderProfile)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .aspectRatio(contentMode: .fill)
                    default:
                        ProgressView()
                    }
                }
                .frame(width: 78,height: 78)
                .background(MeiColor.white)
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .stroke(MeiColor.red, lineWidth: 2)
                }
                Spacer()
            }
            .padding(EdgeInsets(top: 10, leading: 20, bottom: 0, trailing: 20))
        }
    }

    
    var settingList: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing:20){
                ForEach(Array(viewModel.guestSettings.enumerated()), id: \.offset) { index, setting in
                    self.setting(setting)
                }
            }
            .padding(.all, 20)
        }
    }
    
    func setting(_ data:Setting) -> some View {
        HStack(spacing:14) {
            VStack(alignment: .leading, spacing:6) {
                Text(data.title)
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                Text(data.subTitle)
                    .font(MeiFontMontserrat.medium(size: 13))
                    .foregroundColor(MeiColor.gray)
//                    .lineLimit(1)
            }
            Spacer()
                Button { } label: {
                    Image(.iconRightArrow3)
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
                        .tint(MeiColor.red)
                        .frame(width: 4, height: 8)
                }
                .allowsHitTesting(false)
                .frame(width: 19, height: 19)
                .background(MeiColor.lightGray)
                .clipShape(RoundedRectangle(cornerRadius: 5))
            
        }
        .padding(.all, 15)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(MeiColor.lightGray, lineWidth: 1) //highlight
//                .stroke(LocalizedText.verify_your_identity.localized() == data.title ? MeiColor.green : MeiColor.lightGray, lineWidth: 1)
        )
        .onTapGesture {
            debugPrint("setting: list item tapped.")
            settingItemOnTapped(data.title)
        }
    }
    
    //MARK: Function
    
    func settingItemOnTapped(_ title: String) {
        switch title {
        case LocalizedText.account.localized():
            debugPrint("-- account --")
            break;
        case LocalizedText.change_language.localized():
            debugPrint("-- change language --")
            DispatchQueue.main.async {
                self.isActiveChangeLanguageView = true
            }
            break;
        case LocalizedText.faqs.localized():
            debugPrint("-- faqs --")
            self.urlString = Prefs.shared.isFAQ
            self.openLinkViewTitle = LocalizedText.faqs.localized()
            DispatchQueue.main.async {
                print("url value before open Link: \( self.urlString)")
                self.isActiveOpenLinkView = true
            }
            break;
        case LocalizedText.privacy_policy.localized():
            debugPrint("-- privacy policy --")
            DispatchQueue.main.async {
                self.urlString = Prefs.shared.isPrivacyPolicy
                print("url value before open Link: \( self.urlString)")
                self.openLinkViewTitle = LocalizedText.privacy_policy.localized()
                self.isActiveOpenLinkView = true
            }
            break;
        case LocalizedText.terms_and_conditions.localized():
            debugPrint("-- terms and conditions --")
            DispatchQueue.main.async {
                self.urlString = Prefs.shared.isTermsCondition
                print("url value before open Link: \( self.urlString)")
                self.openLinkViewTitle = LocalizedText.terms_and_conditions.localized()
                self.isActiveOpenLinkView = true
            }
            break;
        case LocalizedText.login.localized():
            debugPrint("-- terms and conditions --")
            actionLoginButton()
            break;
        default:
            debugPrint("some thing went wrong")
        }
  
    }

    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("setting: action back button")
        self.dismiss()
    }
    
    //this function called when login button on tapped
    func actionLoginButton() {
        //navigate to login screen
        debugPrint("setting: action logout button")
        Prefs.shared.isAccessToken = ""
        Prefs.shared.isAccessTokenType = ""
        appRootManager.currentRoot = .authentication
    }
    
}

#Preview {
    GuestSettingView()
}
