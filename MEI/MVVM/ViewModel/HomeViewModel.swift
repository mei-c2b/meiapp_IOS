//
//  HomeViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var actualCategories: [Category] = []
    @Published var categories: [Category] = []
    @Published var searchText: String = ""
    @Published var selectedCategoriesIds: [String] = []
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    var loginAttributedString: AttributedString {
        let string = LocalizedText.login.localized()
        var attributedString = AttributedString(string)
        attributedString.foregroundColor = MeiColor.white
        attributedString.font = MeiFontMontserrat.medium(size: 16.0)
        attributedString.underlineStyle = .single
        return attributedString
    }
    
    func callCategoriesApi(_ searchText: String = "", compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.getCategoryApi(parameters: searchText.isEmpty ? nil : ["search_key":searchText]) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    self?.isLoading = false
                    if let responseData = response?.data {
                        self?.selectedCategoriesIds = []
                        self?.actualCategories = responseData
                        self?.categories = responseData
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = failureMsg
                    self?.isLoading = false
                }
                compilation(false)
            }
        }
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
        callCategoriesApi(text) { status in }
       /* let newCategories = actualCategories.compactMap({($0.name ?? "").contains(text) ? $0 : nil})
        debugPrint(newCategories)
        selectedCategoriesIds = []
        categories = newCategories*/ //before use filter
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

