//
//  SupplierAddServiceViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation
import SwiftUI

class SupplierAddServiceViewModel: ObservableObject {
    @Published var service: String = ""
    @Published var category: String = ""
    @Published var subCategory: String = ""
    @Published var unityMeasure: String = ""
    @Published var price: String = ""
    @Published var alertMessage: String?
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @Published var categorySubcategaoryCount: Int = 0
    @Published var data:[String] = []//["Art | Craft"]
    @Published var errorMessage:String = ""
    @Published var isLoading:Bool = false
    
    
    
    
    @Published var selectedCategory: String?
    @Published var selectedCategoryIndex: Int?
    @Published var selectedCategoryID: Int?
    @Published var selectionCategoriesString: [String] = []
    @Published var selectionCategories: [Category] = []
 
    @Published var selectedSubCategory: String?
    @Published var selectedSubCategoryIndex: Int?
    @Published var selectionSubCategoriesString: [String] = []
    @Published var selectionSubCategories: [SubCategory] = []
    
    @Published private var categories: [Category] = []
    
    
//    func validate() -> Bool {
//        var isValid: Bool = false
//        if service.isEmpty {
//            focusedField = .serviceField
//            alertMessage = LocalizedAlertText.please_enter_your_first_name
//        } else if category.isEmpty {
//            focusedField = .categoryField
//            alertMessage = LocalizedAlertText.please_enter_your_last_name
//        } else if subCategory.isEmpty {
//            focusedField = .subCategoryField
//            alertMessage = LocalizedAlertText.please_enter_your_company_name
//        } else if unityMeasure.isEmpty {
//            focusedField = .unityMeasureField
//            alertMessage = LocalizedAlertText.please_select_your_address
//        } else if price.isEmpty {
//            focusedField = .priceField
//            alertMessage = LocalizedAlertText.please_enter_your_apartmentzone_name
//        } else {
//            isValid = true
//        }
//        return isValid
//    }
    
    func callSupplierAddInformationApi(compilation: @escaping (_ status: Bool) -> Void) {
        compilation(true)
    }
    
    func appendCategory() {
        let textArr: [String] = ["Art | Craft", "Art | painting","Art | drawing","Art | model","Art | design"]
        data = data + [textArr.randomElement() ?? "Art | painting"]
        print("Appended data: \(data)")
    }
    
    func callCategoriesApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.getCategoryApi(parameters: nil) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    self?.alertMessage = response?.message ?? ""
                    self?.isLoading = false
                    if let responseData = response?.data {
                        self?.updateCategories(categories: response?.data ?? [])
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = failureMsg
                    self?.alertMessage = failureMsg
                    self?.isLoading = false
                    compilation(false)
                }
            }
        }
    }
    
    private func callPostItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.postItemsApi(parameters: nil) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    self?.alertMessage = response?.message ?? ""
                    self?.isLoading = false
                    compilation(response?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = failureMsg
                    self?.alertMessage = failureMsg
                    self?.isLoading = false
                    compilation(false)
                }
            }
        }
    }
}

extension SupplierAddServiceViewModel {
    
    private func updateCategories(categories: [Category]) {
        self.categories = categories
        selectedCategory = nil
        selectedCategoryIndex = nil
        selectedCategoryID = nil
        selectionCategories = self.categories
        selectionCategoriesString = selectionCategories.map({ $0.name ?? ""})
        clearSubCategories()
    }
    
    func clearSubCategories() {
        selectedSubCategory = nil
        selectedSubCategoryIndex = nil
        selectionSubCategories = []
        selectionSubCategoriesString = []
    }
    
    func updateSubCategories() {
        clearSubCategories()
        if let id = selectedCategoryID {
            if let subCategory: [SubCategory] = selectionCategories.compactMap({ $0.id == id ? $0.sub_categories : nil }).first {
                selectionSubCategories = subCategory
                selectionSubCategoriesString = selectionSubCategories.map({ $0.name ?? ""})
            }
        }
    }
}
