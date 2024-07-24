//
//  SettingsView.swift
//  MEI
//
//  Created by Visions  IOS on 24/07/24.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = SettingsViewModel()
    @State private var isActiveChangeLanguageView: Bool = false
    @State private var pushnotification: Bool = false
    
    var body: some View {
        VStack {
            NavigationLink(destination: SelectAppLanguage(isComingFrom: .SettingsView), isActive: $isActiveChangeLanguageView) {
                EmptyView()
            }
            settingsHeader
            settingsSubHeader
            settingList
            Spacer()
        }
        .navigationBarHidden(true)
    }
    
    var settingsHeader: some View {
        VStack{
            HStack(spacing: 20) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                }
                .frame(width: 20, height: 20)
                Spacer()
                Text(LocalizedText.settings)
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .frame(height: 21)
            .padding(20)
        }
    }
    
    var settingsSubHeader: some View {
        HStack(spacing:14.0) {
            Image(.placeholderProfile)
                .aspectRatio(contentMode: .fit)
                .frame(width: 78, height: 78)
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .stroke(MeiColor.red, lineWidth: 4)
                }
            VStack(alignment: .leading) {
                Text("John Doe")
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                Text("john@dummymail.com")
                    .font(MeiFontMontserrat.medium(size: 13))
                    .foregroundColor(MeiColor.gray)
                    .lineLimit(1)
            }
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
    }
    
    var settingList: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing:20){
                ForEach(Array(viewModel.settings.enumerated()), id: \.offset) { index, setting in
                    self.setting(setting)
                }
            }
            .padding(.all, 20)
            .onAppear {
                viewModel.fetchSettings()
            }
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
                    .lineLimit(1)
            }
            Spacer()
            if data.showToggle == true {
                Toggle("", isOn: $pushnotification)
                    .frame(width:50, height: 30)
            } else {
                Button {
                    
                } label: {
                    Image(.iconRightArrow3)
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
                        .tint(MeiColor.red)
                        .frame(width: 4, height: 8)
                }
                .frame(width: 19, height: 19)
                .background(MeiColor.lightGray)
                .clipShape(RoundedRectangle(cornerRadius: 5))
            }
        }
        .onTapGesture {
            tappedOnTitle(data.title)
        }
        .padding(.all, 15)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(MeiColor.lightGray, lineWidth: 1)
        )
    }
    //MARK: Function
    
    func tappedOnTitle(_ title: String) {
        switch title {
        case LocalizedText.account:
            print("-- account --")
        case LocalizedText.change_language:
            print("-- change language --")
            self.isActiveChangeLanguageView = true
        case LocalizedText.bank_account_details:
            print("-- bank account details --")
        case LocalizedText.push_notifications:
            print("-- push notifications --")
        case LocalizedText.faqs:
            print("-- faqs --")
        case LocalizedText.privacy_policy:
            print("-- privacy policy --")
        case LocalizedText.terms_and_conditions:
            print("-- terms and conditions --")
        case LocalizedText.logout:
            print("-- logout --")
        case LocalizedText.delete_account:
            print("-- delete account --")
        default:
            print("some thing went wrong")
        }
  
    }
    
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
}

#Preview {
    SettingsView()
}
