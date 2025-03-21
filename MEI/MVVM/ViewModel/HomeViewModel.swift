//
//  HomeViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI
import Combine

class HomeViewModel: ObservableObject {
   
//    weak var actualCategories: [Category] = []
    @Published var categories: [Category] = []
    @Published var categorySearchText: String = ""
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
     
    // MARK: - Properties for cancellation of async tasks (if needed)
       private var cancellables = Set<AnyCancellable>() // If you are using Combine
       private var task: Task<Void, Never>? // To hold reference for async tasks if needed
    

   
    
    // MARK: - API Call Method
      func callCategoriesApi(_ searchText: String = "", compilation: @escaping (_ status: Bool) -> Void) {
          DispatchQueue.main.async {
              self.isLoading = true
          }

          // Cancel any previous async task (if needed)
          task?.cancel()

          task = Task {
              APIServices.shared.getCategoryApi(parameters: searchText.isEmpty ? nil : ["search_key": searchText], requestId: "home category api") { response in
                  DispatchQueue.main.async { [weak self] in
                      self?.errorMessage = response?.message ?? ""
                      self?.isLoading = false
                      if let responseData = response?.data?.categories {
                          self?.selectedCategoriesIds = []
//                          self?.actualCategories = responseData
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
    
//    func callCategoriesApi(_ searchText: String = "", compilation: @escaping (_ status: Bool) -> Void) {
//        DispatchQueue.main.async {
//            self.isLoading = true
//        }
//        Task {
//            APIServices.shared.getCategoryApi(parameters: searchText.isEmpty ? nil : ["search_key":searchText]) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.errorMessage = response?.message ?? ""
//                    self?.isLoading = false
//                    if let responseData = response?.data {
//                        self?.selectedCategoriesIds = []
//                        self?.actualCategories = responseData
//                        self?.categories = responseData
//                    }
//                }
//                DispatchQueue.main.async {
//                    compilation(response?.statusCode == 200)
//                }
//            } failure: { failureMsg in
//                DispatchQueue.main.async { [weak self] in
//                    self?.errorMessage = failureMsg
//                    self?.isLoading = false
//                }
//                DispatchQueue.main.async {
//                    compilation(false)
//                }
//            }
//        }
//    }
    
    func searchCategories() {
//        if (categorySearchText.isEmpty == false) {
//            filterCategory()
//        } else {
//            categories = actualCategories
//        }
    }
    
    private func filterCategory() {
        assert(categorySearchText.isEmpty == false, "category search text is not found!")
        let text: String = categorySearchText.removeWhitespaces()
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
    
    func cancelCategoryApi() {
        APIManager.shared.cancelRequest(withRequestId: "home category api")
    }
    
// MARK: - Deinit Method for Manual Cleanup
    deinit {
        // Cancel any ongoing async task or subscription when the view model is deallocated
        task?.cancel()
        cancellables.removeAll() // Remove any Combine subscriptions if they exist
        print("HomeViewModel has been deallocated")
    }
   
}

