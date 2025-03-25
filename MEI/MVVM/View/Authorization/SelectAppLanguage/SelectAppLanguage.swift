//
//  SelectAppLanguage.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct SelectAppLanguage: View {
//    @EnvironmentObject var localizationManager: LocalizationManager
//    @AppStorage("selectedLanguage") private var language = LocalizationManager.shared.language
//    @EnvironmentObject var languageManager: LanguageManager
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject private var viewModel = SelectAppLanguageViewModel()
    @State private var selectedLanguageIndex: Int?
    @State private var isActiveOnboardingView: Bool = false
//    @State private var isActiveDashboardView: Bool = false
    @State var isComingFrom: ViewIdentifier?
    @State private var showAlert: Bool = false
//    @EnvironmentObject var networkMonitor: NetworkMonitor
    
    var body: some View {
       
            NavigationLink(destination: OnboardingView(), isActive: $isActiveOnboardingView){
                EmptyView()
            }
            ZStack {
                VStack(spacing: 0) {
                    //                if #available(iOS 16.0, *) {
                    //                    VStack {
                    //                        
                    //                    }
                    //                    .navigationDestination(isPresented: $isActiveOnboardingView) {
                    //                        OnboardingView()
                    //                    }
                    ////                    .navigationDestination(isPresented: $isActiveDashboardView) {
                    ////                        DashboardView(selectedTab: DashboardScreens.account.rawValue)
                    ////                    }
                    //                } else {
                    //                    NavigationLink(destination: OnboardingView(), isActive: $isActiveOnboardingView){
                    //                        EmptyView()
                    //                    }
                    //                    //        NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView){
                    //                    //            EmptyView()
                    //                    //        }
                    ////                    NavigationLink(destination: DashboardView(selectedTab: DashboardScreens.account.rawValue), isActive: $isActiveDashboardView) {
                    ////                        EmptyView()
                    ////                    }
                    //                }
                    if isComingFrom == .SettingsView || isComingFrom == .GuestSettingView {
                        changeLanguageHeader
                    } else {
                        selectAppLanguageHeader
                    }
                    VStack(spacing: 0){
                        Text("").frame(height: isComingFrom == .SettingsView ? 10 : isComingFrom == .GuestSettingView ? 10 : 0)
                        GeometryReader { scrollContainerGeometryReader in
                            ScrollView(showsIndicators: false) {
                                LazyVGrid(columns: Array(repeating: GridItem(.fixed((scrollContainerGeometryReader.size.width-20)/2), spacing: 20), count: 2), spacing: 20) {
                                    ForEach(Array(viewModel.languages.enumerated()), id: \.offset) { index, language in
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(.white)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 10)
                                                        .stroke(((selectedLanguageIndex == index) ? MeiColor.red : MeiColor.lightGray), lineWidth: (selectedLanguageIndex == index) ? 1 : 1)
                                                    //                                                    .stroke((language.default_language ? MeiColor.red : MeiColor.lightGray), lineWidth: language.default_language ? 1 : 1)
                                                )
                                                .onAppear{
                                                    //                                                print("links are: " + ServerURL.imageUrl + language.icon)
                                                }
                                            VStack(spacing:20){
                                                /*
                                                 AsyncImage(url: URL(string: "https://images.pexels.com/photos/19808114/pexels-photo-19808114/free-photo-of-an-orange-cat-wrapped-in-a-white-duvet.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1")) { image in
                                                 image.resizable()
                                                 } placeholder: {
                                                 Color.red
                                                 }
                                                 .clipShape(Circle())
                                                 .padding(0)
                                                 .frame(width: 64, height: 64)
                                                 */
                                                /*
                                                 AsyncImageView(url: URL(string: "https://images.pexels.com/photos/19808114/pexels-photo-19808114/free-photo-of-an-orange-cat-wrapped-in-a-white-duvet.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1")!)
                                                 .clipShape(Circle())
                                                 .padding(0)
                                                 .frame(width: 64, height: 64)
                                                 */
                                                AsyncImage(url: URL(string: ServerURL.imageUrl+(language.icon ?? ""))) { phase in
                                                    switch phase {
                                                    case .failure:
                                                        Image("placeholder_image")
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fill)
                                                    default:
                                                        ProgressView()
                                                    }
                                                }
                                                .frame(width: 64, height: 64)
                                                .clipShape(Circle())
                                                Text(language.name)
                                                    .font(MeiFontMontserrat.semiBold(size:18))
                                                    .multilineTextAlignment(.center)
                                            }
                                        }
                                        .onTapGesture(perform: {
                                            self.selectedLanguageIndex = index
                                        })
                                        .frame(width: (scrollContainerGeometryReader.size.width-24)/2, height: 153)
                                        .padding(.vertical, 1.0)
                                    }
                                    
                                }
                                .padding(0)
                            }
                            .frame(width: scrollContainerGeometryReader.size.width)
                            //                    .frame(minHeight: scrollContainerGeometryReader.size.height)
                            .padding(.vertical, isComingFrom == .SettingsView ? 0 : isComingFrom == .GuestSettingView ? 0 : 30)
                        }
                    }
                    //            Spacer().frame(height: 20)
                    if viewModel.languages.count > 0 {
                        Button {
                            isComingFrom == .SettingsView ? actionUpdateLanguage() : actionSelectLanguage()
                        } label: {
                            Text(isComingFrom == .SettingsView ? LocalizedText.update.localized() : isComingFrom == .GuestSettingView ? LocalizedText.update.localized().uppercased() : LocalizedText.select.localized().uppercased())
                                .font(MeiFontMontserrat.extraBold(size: 16.0))
                                .foregroundColor(MeiColor.white)
                                .frame(maxWidth: .infinity)
                                .contentShape(Rectangle())
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(LinearGradient.buttonGradient)
                        .clipShape(RoundedRectangle(cornerRadius: 7.0))
                    }
                    Spacer().frame(height: 20)
                    
                }
                .padding(.horizontal, 20)
                .task {
                    viewModel.callLanguageApi { status in
                        showAlert = !status
                        findSelectedLanguageIndex()
                    }
                }
                .alert(isPresented: $showAlert) {
                    Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
                }
                .navigationBarHidden(true)
                if viewModel.isLoading {
                    SpinnerView()
                }
//                if networkMonitor.isConnected == false {
//                    
//                    NoNetworkView()
//                        .background(.white)
//                        .onAppear {
//                            self.enableLightStatusBar(viewName: .None)
//                        }
//                }
            }
        
    }
    
    
    var selectAppLanguageHeader: some View {
        VStack(spacing: 0) {
            Text("")
                .frame(height: 20)
            Text(LocalizedText.selectAppLanguage.localized())
                .font(MeiFontMontserrat.extraBold(size: 22.0))
                .multilineTextAlignment(.center)
            Spacer().frame(height: 6.0)
            TitleUnderlineView()
            Spacer().frame(height: 15.0)
            Text(LocalizedText.selectAppLanguageSubTitle.localized())
                .font(MeiFontMontserrat.medium(size: 15.0))
                .foregroundColor(MeiColor.gray)
                .multilineTextAlignment(.center)
        }
    }
    
    var changeLanguageHeader: some View {
        VStack(spacing:0) {
            HStack(spacing: 0) {
                Button { actionBackButton() } label: {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 8, height: 13)
                }
                .frame(width: 20)
                Text(LocalizedText.change_language.localized())
//                Text("Change Language".localized(localizationManager.language))
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
               Spacer() .frame(width: 20)
            }
        }
        .frame(height: 60)
    }
    
    private func handleAppLanguage(selectedlanguage index: Int) {
        Prefs.shared.isSelectedAppLanguage = viewModel.languages[index]
        self.selectedLanguageIndex = nil
    
        if isComingFrom == .SettingsView || isComingFrom == .GuestSettingView {
            //back to previous view
//             dismiss()
//            isActiveDashboardView = true
            if appRootManager.currentRoot == .dashboard {
                appRootManager.currentRoot = .showDashboard
            } else {
                appRootManager.currentRoot = .dashboard
            }
        } else {
            //navigate to onboarding screen
            self.isActiveOnboardingView = true
        }
    }
    
    private func findSelectedLanguageIndex() {
        let lang = Prefs.shared.isSelectedAppLanguage
        if let index = viewModel.languages.firstIndex(where: { $0.code == lang.code }) {
//            print("The index of the first match is \(index).")
            selectedLanguageIndex = index
        } else {
//            print("No language match found.")
        }
    }
    
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
    func actionSelectLanguage() {
        print("select app language: action select button")
        self.selectedLanguageIndex != nil ? handleAppLanguage(selectedlanguage: self.selectedLanguageIndex!) : print("selected language Index not found!")
    }
    
    func actionUpdateLanguage() {
        print("select app language: action update button")
        if let idx = self.selectedLanguageIndex {
//            let languageID = viewModel.languages[self.selectedLanguageIndex!].id
            let languageID = viewModel.languages[idx].id
            viewModel.callUpdateLanguageApi(languageID: languageID) { status in
                if status {
                    self.selectedLanguageIndex != nil ? handleAppLanguage(selectedlanguage: self.selectedLanguageIndex!) : print("change languageIndex not found!")
                } else {
                    showAlert = true
                }
            }
        }
    }

}

#Preview {
    SelectAppLanguage()
}



