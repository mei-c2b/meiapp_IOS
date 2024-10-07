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
//    @Published var category: String = ""
//    @Published var subCategory: String = ""
//    @Published var unityMeasure: String = ""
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
    

//    <string name="please_select_your_gender">Please select your gender</string>
//    <string name="please_enter_your_information">Please enter your information</string>
//    <string name="please_enter_your_document_number">Please enter your document number</string>
//    <string name="please_select_your_document_type">Please select your document type</string>
//    <string name="incomplete_document_approval">Incomplete Document Approval</string>
//    <string name="documents_approved">Documents Approved</string>
//    <string name="are_you_sure_you_want_to_delete_the_item">Are you sure you want to delete the item</string>
//    <string name="delete_item">Delete Item</string>
//    <string name="please_add_portfolio_items">Please add portfolio items</string>
//    
    
    func validate() -> Bool {
        var isValid: Bool = false
        if service.isEmpty {
//            focusedField = .serviceField
            alertMessage = LocalizedAlertText.please_enter_the_item_name
        } else if arrSelectedCategories.count == 0 {
            //            focusedField = .categoryField
            alertMessage = LocalizedAlertText.please_add_category_plus_icon_on_tapped
//        } else if category.isEmpty {
////            focusedField = .categoryField
//            alertMessage = LocalizedAlertText.please_select_category
//        } else if subCategory.isEmpty {
////            focusedField = .subCategoryField
//            alertMessage = LocalizedAlertText.please_select_subcategory
        } else if (selectedUnityMeasure ?? "").isEmpty {
//            focusedField = .unityMeasureField
            alertMessage = LocalizedAlertText.please_enter_select_the_unit_of_measure
        } else if quantity.isEmpty {
//            focusedField = .unityMeasureField
            alertMessage = LocalizedAlertText.please_enter_the_quantity
        } else if price.isEmpty {
//            focusedField = .priceField
            alertMessage = LocalizedAlertText.please_enter_the_price
        } else {
            isValid = true
        }
        return isValid
    }
    
    func validateAddCategories() -> Bool {
        var isValid: Bool = false
        if (selectedCategory ?? "").isEmpty {
            alertMessage = LocalizedAlertText.please_select_category
        } else if (selectedSubCategory ?? "").isEmpty {
            alertMessage = LocalizedAlertText.please_select_subcategory
        } else {
            isValid = true
        }
        return isValid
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
        
        
        //        do {
        //            let encoder = JSONEncoder()
        //            encoder.outputFormatting = .prettyPrinted // Optional: for pretty printed JSON
        //            let jsonData = try encoder.encode(request.category_sub_category)
        //
        //            // Convert jsonData to String for easier reading (optional)
        //            if let jsonString = String(data: jsonData, encoding: .utf8) {
        //                print(jsonString)
        //
        //                param["category_sub_category"] = jsonString
        //            }
        //        } catch {
        //            print("Error encoding JSON: \(error)")
        //        }
        //
        //        var someDict: [[String:Any]] = [[:]]
        //
        //        ForEach (Array((request.category_sub_category ?? []).enumerated())) { index, item in
        //
        //        }
        //
        
        var categorySubCatArray = NSMutableArray()
        for i in 0..<(request.category_sub_category?.count ?? 0) {
            let dict = NSMutableDictionary()
            if request.category_sub_category![i].category_id != nil {
                dict .setValue(request.category_sub_category![i].category_id, forKey: "category_id")
            }
            if request.category_sub_category![i].category_name != nil {
                dict .setValue(request.category_sub_category![i].category_name, forKey: "category_name")
            }
            if request.category_sub_category![i].sub_category_id != nil {
                dict .setValue(request.category_sub_category![i].sub_category_id, forKey: "sub_category_id")
            }
            if request.category_sub_category![i].sub_category_name != nil {
                dict .setValue(request.category_sub_category![i].sub_category_name, forKey: "sub_category_name")
            }
            categorySubCatArray.add(dict)
        }
        
        param["category_sub_category"] = categorySubCatArray
//        param["category_sub_category"] = request.category_sub_category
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
    
    func removeSelectedCategory(item:String) {
//        data = data.compactMap({ $0 == item ? nil : $0 })
        if let index = data.firstIndex(where: { $0 == item }) {
            arrSelectedCategories.remove(at: index)
            data.remove(at: index)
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
