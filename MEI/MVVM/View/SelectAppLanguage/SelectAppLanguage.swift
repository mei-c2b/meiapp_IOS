//
//  SelectAppLanguage.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import SwiftUI

struct SelectAppLanguage: View {
    @ObservedObject var viewModel = SelectAppLanguageViewModel()
    @State private var selectedLanguageIndex: Int?
    private var columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    @State private var isActiveGirdItemView: Bool = false
    var body: some View {
        NavigationLink(destination: GirdItemView(), isActive: $isActiveGirdItemView){
            EmptyView()
        }
        VStack {
            Text("")
                .frame(height: 20)
            Text(LocalizedText.selectAppLanguage)
                .font(MeiFontMontserrat.extraBold())
                .multilineTextAlignment(.center)
            TitleUnderlineView()
            Text(LocalizedText.selectAppLanguageSubTitle)
                .font(MeiFontMontserrat.medium())
                .foregroundColor(MeiColor.gray)
                .multilineTextAlignment(.center)
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(Array(viewModel.languages.enumerated()), id: \.offset) { index, language in
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(.white)
                                .shadow(color: MeiColor.shadow,radius: 6.0, x: 0, y: 0)
                                .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(MeiColor.red, lineWidth: (selectedLanguageIndex == index) ? 2 : 0)
                                    )
                            VStack(spacing:20){
                                Image(language.0)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .clipShape(Circle())
                                    .padding(0)
                                    .frame(width: 64, height: 64)
                                
                                Text(language.1)
                                    .font(MeiFontMontserrat.semiBold(size:18))
                                    .multilineTextAlignment(.center)
                            }
                        }
                        .onTapGesture(perform: {
                            self.selectedLanguageIndex = index
                        })
                        .frame(width: 150, height: 150)
                        .padding(0)
                        .padding(.top, 10.0)
                        
                    }
                    
                }
                .padding(0)
            }
            
            .frame(maxHeight: .infinity)
            .padding(.vertical, 20)
            
            Button {
                if self.selectedLanguageIndex != nil {
                    handleAppLanguage(selectedlanguage: self.selectedLanguageIndex!)
                }
            } label: {
                Text(LocalizedText.select)
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
            .padding(.horizontal, 10)
            
            
        }
        .padding(.horizontal, 20)
        .navigationBarBackButtonHidden()
    }
    
    func handleAppLanguage(selectedlanguage index: Int) {
        switch "\(index)" {
        case "0": //english
            Prefs.shared.isSelectedAppLanguage = "en"
        case "1": //french
            Prefs.shared.isSelectedAppLanguage = "fr"
        case "2": //portuguese
            Prefs.shared.isSelectedAppLanguage = "pt"
        case "3": //spanish
            Prefs.shared.isSelectedAppLanguage = "es"
        case "4": //italian
            Prefs.shared.isSelectedAppLanguage = "it"
        case "5": //german
            Prefs.shared.isSelectedAppLanguage = "de"
        default:
            print("something's went wrong!")
        }
        self.selectedLanguageIndex = nil
        self.viewModel.reloadLanguages()
        self.isActiveGirdItemView = true
    }
    
}

#Preview {
    SelectAppLanguage()
}
