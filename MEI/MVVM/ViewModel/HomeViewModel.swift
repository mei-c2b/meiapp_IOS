//
//  HomeViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var actualCategories: [(ImageResource, String)] = []
    @Published var categories: [(ImageResource, String)] = []
    @Published var searchText: String = ""
    @Published var selectedCategoriesIds: [String] = []
    
    var loginAttributedString: AttributedString {
        let string = LocalizedText.login.localized()
        var attributedString = AttributedString(string)
        attributedString.foregroundColor = MeiColor.white
        attributedString.font = MeiFontMontserrat.medium(size: 16.0)
        attributedString.underlineStyle = .single
        return attributedString
    }
    
    func fetchCategories() {
        actualCategories = [
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education"),
            (ImageResource.education, "Education")
        ]
        categories = actualCategories
    }
    
    func searchCategories() {
        if (searchText.isEmpty == false) {
            filterCategory()
        } else {
            categories = actualCategories
        }
    }
    
    private func filterCategory() {
        assert(searchText.isEmpty == false, "category search text is not found!")
        let text: String = searchText.removeWhitespaces()
        let newCategories = actualCategories.compactMap({$0.1.contains(text) ? $0 : nil})
        debugPrint(newCategories)
        categories = newCategories
    }
    
    func isSelected(_ id: String) -> Bool {
        return selectedCategoriesIds.contains(id)
    }
    
    func addSelection(_ id: String) {
        selectedCategoriesIds.append(id)
    }
    
    func removeSelection(_ id: String) {
        selectedCategoriesIds.removeAll { $0 == id }
    }
   
}

