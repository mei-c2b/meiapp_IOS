//
//  SelectAppLanguageViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import Foundation

class SelectAppLanguageViewModel: ObservableObject {
    @Published var languages: [(ImageResource, String)] = [
        (ImageResource.languageEnglish, LocalizedText.english),
        (ImageResource.languageFrench, LocalizedText.french),
        (ImageResource.languagePortuhuese, LocalizedText.portuguese),
        (ImageResource.languageSpanish, LocalizedText.spanish),
        (ImageResource.languageItalian, LocalizedText.italian),
        (ImageResource.languageGerman, LocalizedText.german)
    ]
    
    func reloadLanguages() {
        languages = [
            (ImageResource.languageEnglish, LocalizedText.english),
            (ImageResource.languageFrench, LocalizedText.french),
            (ImageResource.languagePortuhuese, LocalizedText.portuguese),
            (ImageResource.languageSpanish, LocalizedText.spanish),
            (ImageResource.languageItalian, LocalizedText.italian),
            (ImageResource.languageGerman, LocalizedText.german)
        ]
    }
}
