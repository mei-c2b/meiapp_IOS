//
//  SelectAppLanguage.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct SelectAppLanguage: View {
    @EnvironmentObject private var appRootManager: AppRootManager
//    @EnvironmentObject var localizationManager: LocalizationManager
//    @AppStorage("selectedLanguage") private var language = LocalizationManager.shared.language
//    @EnvironmentObject var languageManager: LanguageManager
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = SelectAppLanguageViewModel()
//    @State private var selectedLanguageIndex: Int?
    @State private var isActiveOnboardingView: Bool = false
    @State private var isActiveDashboardView: Bool = false
    @State var isComingFrom: ViewIdentifier?
    @State private var showAlert: Bool = false
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                if #available(iOS 16.0, *) {
                    VStack {
                        
                    }
                    .navigationDestination(isPresented: $isActiveOnboardingView) {
                        OnboardingView()
                    }
                    .navigationDestination(isPresented: $isActiveDashboardView) {
                        DashboardView(selectedTab: DashboardScreens.account.rawValue)
                    }
                } else {
                    NavigationLink(destination: OnboardingView(), isActive: $isActiveOnboardingView){
                        EmptyView()
                    }
                    //        NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView){
                    //            EmptyView()
                    //        }
                    NavigationLink(destination: DashboardView(selectedTab: DashboardScreens.account.rawValue), isActive: $isActiveDashboardView) {
                        EmptyView()
                    }
                }
                if isComingFrom == .SettingsView {
                    changeLanguageHeader
                } else {
                    selectAppLanguageHeader
                }
                VStack(spacing: 0){
                    Text("").frame(height: isComingFrom == .SettingsView ? 10 : 0)
                    GeometryReader { scrollContainerGeometryReader in
                        ScrollView {
                            LazyVGrid(columns: Array(repeating: GridItem(.fixed((scrollContainerGeometryReader.size.width-20)/2), spacing: 20), count: 2), spacing: 20) {
                                ForEach(Array(viewModel.languages.enumerated()), id: \.offset) { index, language in
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(.white)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 10)
//                                                    .stroke(((selectedLanguageIndex == index) ? MeiColor.red : MeiColor.lightGray), lineWidth: (selectedLanguageIndex == index) ? 1 : 1)
                                                    .stroke((language.default_language ? MeiColor.red : MeiColor.lightGray), lineWidth: language.default_language ? 1 : 1)
                                            )
                                        VStack(spacing:20){
                                            Image(language.code)
                                                .resizable()
                                                .aspectRatio(contentMode: .fill)
                                                .clipShape(Circle())
                                                .padding(0)
                                                .frame(width: 64, height: 64)
                                            
                                            Text(language.name)
                                                .font(MeiFontMontserrat.semiBold(size:18))
                                                .multilineTextAlignment(.center)
                                        }
                                    }
                                    .onTapGesture(perform: {
//                                        self.selectedLanguageIndex = index
                                    })
                                    .frame(width: (scrollContainerGeometryReader.size.width-24)/2, height: 153)
                                    .padding(.vertical, 1.0)
                                }
                                
                            }
                            .padding(0)
                        }
                        .frame(width: scrollContainerGeometryReader.size.width)
                        //                    .frame(minHeight: scrollContainerGeometryReader.size.height)
                        .padding(.vertical, isComingFrom == .SettingsView ? 0 : 30)
                    }
                }
                //            Spacer().frame(height: 20)
                Button {
                    print("action select button")
//                    if self.selectedLanguageIndex != nil {
//                        handleAppLanguage(selectedlanguage: self.selectedLanguageIndex!)
//                    }
                } label: {
                    Text(isComingFrom == .SettingsView ? LocalizedText.update.localized() : LocalizedText.select.localized().uppercased())
                        .font(MeiFontMontserrat.extraBold(size: 16.0))
                        .foregroundColor(MeiColor.white)
                        .frame(maxWidth: .infinity)
                        .contentShape(Rectangle())
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(LinearGradient.buttonGradient)
                .clipShape(RoundedRectangle(cornerRadius: 7.0))
                Spacer().frame(height: 20)
                
            }
            .onAppear {
//                let lang = Prefs.shared.isSelectedAppLanguage
//                switch lang {
//                case SelectedLanguage.english.rawValue:
//                    selectedLanguageIndex = 0
//                case SelectedLanguage.french.rawValue:
//                    selectedLanguageIndex = 1
//                case SelectedLanguage.portuguese.rawValue:
//                    selectedLanguageIndex = 2
//                case SelectedLanguage.spanish.rawValue:
//                    selectedLanguageIndex = 3
//                case SelectedLanguage.italian.rawValue:
//                    selectedLanguageIndex = 4
//                case SelectedLanguage.german.rawValue:
//                    selectedLanguageIndex = 5
//                default:
//                    print("language not matched")
//                }
            }
            .padding(.horizontal, 20)
            .task {
                viewModel.callLanguageApi { status in
                    showAlert = !status
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            //        .navigationBarBackButtonHidden()
            .navigationBarHidden(true)
            //        .onAppear {
            //                    Bundle.setLanguage(languageManager.currentLanguage)
            //                }

            if viewModel.isLoading {
                SpinnerView()
            }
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
                        .frame(width: 6, height: 11)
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
    
    func handleAppLanguage(selectedlanguage index: Int) {
        switch "\(index)" {
        case "0": //english
            Prefs.shared.isSelectedAppLanguage = "en"
//            localizationManager.language = .english
//            LocalizationManager.shared.language = .english
//            languageManager.currentLanguage = "en"
        case "1": //french
            Prefs.shared.isSelectedAppLanguage = "fr"
//            localizationManager.language = .french
//            LocalizationManager.shared.language = .french
//            languageManager.currentLanguage = "fr"
         
        case "2": //portuguese
            Prefs.shared.isSelectedAppLanguage = "pt"
//            localizationManager.language = .portuguese
//            LocalizationManager.shared.language = .portuguese
//            languageManager.currentLanguage = "pt"
        case "3": //spanish
            Prefs.shared.isSelectedAppLanguage = "es"
//            localizationManager.language = .spanish
//            LocalizationManager.shared.language = .spanish
//            languageManager.currentLanguage = "es"
           
        case "4": //italian
            Prefs.shared.isSelectedAppLanguage = "it"
//            localizationManager.language = .italian
//            LocalizationManager.shared.language = .italian
//            languageManager.currentLanguage = "it"
        case "5": //german
            Prefs.shared.isSelectedAppLanguage = "de"
//            localizationManager.language = .german
//            LocalizationManager.shared.language = .german
//            languageManager.currentLanguage = "de"
        default:
            print("something's went wrong!")
        }
//        self.selectedLanguageIndex = nil
//        self.viewModel.reloadLanguages()
        
        
        if isComingFrom == .SettingsView {
            //back to previous view
//             dismiss()
            
            self.isActiveDashboardView = true
        } else {
            //navigate to onboarding screen	
            self.isActiveOnboardingView = true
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
    SelectAppLanguage()
}


