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
    @Published var unityMeasureID: Int?
    @Published var quantity: String = ""
    @Published var price: String = ""
    @Published var alertMessage: String?
//    @FocusState private var focusedField: Field?
//    @FocusState private var focusedView: FocusedView?
    @Published var categorySubcategaoryCount: Int = 0
    @Published var data:[String] = []
    @Published var arrSelectedCategories:[SupplierCategorySubCategory] = []
    @Published var errorMessage:String = ""
    @Published var isLoading:Bool = false
    
    

    @Published var selectedCategory: String?
    @Published var selectedCategoryIndex: Int?
    @Published var selectedCategoryID: Int?
    @Published var selectionCategoriesString: [String] = []
    @Published var selectionCategories: [Category] = []
 
    @Published var selectedSubCategory: String?
    @Published var selectedSubCategoryIndex: Int?
    @Published var selectedSubCategoryID: Int?
    @Published var selectionSubCategoriesString: [String] = []
    @Published var selectionSubCategories: [SubCategory] = []
    
    @Published var categories: [Category] = []
    
    
    @Published var selectedUnityMeasure: String?
    @Published var selectedUnityMeasureIndex: Int?
    @Published var selectionUnityMeasure = [
        LocalizedText.hourly.localized(),
        LocalizedText.quantity.localized()
       ]
    

    
    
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
    
    
//    func appendCategory() {
//        let textArr: [String] = ["Art | Craft", "Art | painting","Art | drawing","Art | model","Art | design"]
//        data = data + [textArr.randomElement() ?? "Art | painting"]
//        print("Appended data: \(data)")
//    }
    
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
    
    func callPostItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            let params = itemsParams(request: CreateItemsRequest(currency_id: 1, supplier_id: 1, item_name: service, item_unit: "\(unityMeasureID ?? 0)", item_quantity: Int(quantity), item_price: Int(price) ?? 0, status: "1", category_sub_category: arrSelectedCategories))
            APIServices.shared.postItemsApi(parameters: params) { response in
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
    
    private func itemsParams(request: CreateItemsRequest) -> [String:Any] {
        var param: [String:Any] = [:]
        
        
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted // Optional: for pretty printed JSON
            let jsonData = try encoder.encode(request.category_sub_category)
            
            // Convert jsonData to String for easier reading (optional)
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print(jsonString)
                
                param["category_sub_category"] = jsonString
            }
        } catch {
            print("Error encoding JSON: \(error)")
        }
      
        param["item_name"] = request.item_name ?? ""
        param["currency_id"] = request.currency_id ?? ""
        param["supplier_id"] = request.supplier_id ?? ""
        
        param["item_unit"] = request.item_unit ?? ""
        param["item_quantity"] = request.item_quantity ?? ""
        param["item_price"] = request.item_price ?? ""
        param["status"] = request.status ?? ""
            
        return param
    }
}

extension SupplierAddServiceViewModel {
    
    func removeSelectedCategory(index: Int) {
        if arrSelectedCategories.count > index {
            arrSelectedCategories.remove(at: index)
            data.remove(at: index)
        }
    }
    
    func appendSelectedCategory() {
        if selectedCategoryID != nil && selectedCategory != nil && selectedCategoryID != nil && selectedCategoryID != nil {
            let item: SupplierCategorySubCategory = SupplierCategorySubCategory(category_id: selectedCategoryID, category_name: selectedCategory, sub_category_id: selectedSubCategoryID, sub_category_name: selectedSubCategory)
            arrSelectedCategories.append(item)
            data.append("\(selectedCategory ?? "") | \(selectedSubCategory ?? "")")
            selectedCategory = nil
            selectedCategoryIndex = nil
            selectedCategoryID = nil
            clearSubCategories()
        } else {
//            errorMessage = "something went wrong!"
        }
    }
    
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
        selectedSubCategoryID = nil
        selectionSubCategories = []
        selectionSubCategoriesString = []
    }
    
    private func updateSubCategories() {
        clearSubCategories()
        if let id = selectedCategoryID {
            if let subCategory: [SubCategory] = selectionCategories.compactMap({ $0.id == id ? $0.sub_categories : nil }).first {
                selectionSubCategories = subCategory
                selectionSubCategoriesString = selectionSubCategories.map({ $0.name ?? ""})
            }
        }
    }
}
