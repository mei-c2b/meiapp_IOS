//
//  SelectAppLanguageViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import Foundation

class SelectAppLanguageViewModel: ObservableObject {
    @Published var languages: [(ImageResource, String)] = [
        (ImageResource.languageEnglish, LocalizedText.english.localized()),
        (ImageResource.languageFrench, LocalizedText.french.localized()),
        (ImageResource.languagePortuhuese, LocalizedText.portuguese.localized()),
        (ImageResource.languageSpanish, LocalizedText.spanish.localized()),
        (ImageResource.languageItalian, LocalizedText.italian.localized()),
        (ImageResource.languageGerman, LocalizedText.german.localized())
    ]
    
    func reloadLanguages() {
        languages = [
            (ImageResource.languageEnglish, LocalizedText.english.localized()),
            (ImageResource.languageFrench, LocalizedText.french.localized()),
            (ImageResource.languagePortuhuese, LocalizedText.portuguese.localized()),
            (ImageResource.languageSpanish, LocalizedText.spanish.localized()),
            (ImageResource.languageItalian, LocalizedText.italian.localized()),
            (ImageResource.languageGerman, LocalizedText.german.localized())
        ]
    }
}
