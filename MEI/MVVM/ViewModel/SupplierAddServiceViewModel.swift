//
//  SupplierAddServiceViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation
import SwiftUI

class SupplierAddServiceViewModel: ObservableObject {
    @Published var image = UIImage(named: "placeholder_add_ supplier_service2")!
    let placeholderItem: UIImage = UIImage(named: "placeholder_add_ supplier_service2")!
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
    @Published var arrSelectedCategoriesString:[String] = []
    @Published var arrSelectedCategories:[PortfolioItemCategories] = []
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
    
    
    @Published var selectedMeasurmentUnit: String?
    @Published var selectedMeasurmentUnitIndex: Int?
    @Published var selectedMeasurmentUnitID: Int?
    @Published var arrMeasurmentUnitsString: [String] = []
    @Published var arrMeasurmentUnits: [MeasurementUnit] = []
    
    @Published var categories: [Category] = []
    
    
    @Published var selectedUnityMeasure: String?
    @Published var selectedUnityMeasureIndex: Int?
    @Published var selectionUnityMeasure = [
        LocalizedText.hourly.localized(),
        LocalizedText.quantity.localized()
       ]
    @Published var portfolioItem: PortfolioItem?
    
    func validate() -> Bool {
        var isValid: Bool = false
        if service.isEmpty {
//            focusedField = .serviceField
            alertMessage = LocalizedAlertText.please_enter_the_item_name.localized()
        } else if arrSelectedCategories.count == 0 {
            //            focusedField = .categoryField
            alertMessage = LocalizedAlertText.please_select_category.localized()
//            alertMessage = LocalizedAlertText.please_add_category_plus_icon_on_tapped.localized()
//        } else if category.isEmpty {
////            focusedField = .categoryField
//            alertMessage = LocalizedAlertText.please_select_category.localized()
//        } else if subCategory.isEmpty {
////            focusedField = .subCategoryField
//            alertMessage = LocalizedAlertText.please_select_subcategory.localized()
        } else if (selectedUnityMeasure ?? "").isEmpty {
//            focusedField = .unityMeasureField
            alertMessage = LocalizedAlertText.please_enter_select_the_unit_of_selling.localized()
        } else if (unityMeasureID == UnityMeasure.quantity.rawValue && quantity.isEmpty) {
//            focusedField = .unityMeasureField
            alertMessage = LocalizedAlertText.please_enter_the_quantity.localized()
        } else if (unityMeasureID == UnityMeasure.quantity.rawValue && selectedMeasurmentUnitID == nil) {
//            focusedField = .unityMeasureField
            alertMessage = LocalizedAlertText.please_enter_select_the_unit_of_measure.localized()
        } else if price.isEmpty {
//            focusedField = .priceField
            alertMessage = LocalizedAlertText.please_enter_the_price.localized()
        } else {
            isValid = true
        }
        return isValid
    }
    
    func validateAddCategories() -> Bool {
        var isValid: Bool = false
        if (selectedCategory ?? "").isEmpty {
            alertMessage = LocalizedAlertText.please_select_category.localized()
        } else if (selectedSubCategory ?? "").isEmpty {
            alertMessage = LocalizedAlertText.please_select_subcategory.localized()
        } else {
            isValid = true
        }
        return isValid
    }
    
    func callCategoriesApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.getCategoryApi(parameters: nil, requestId: "supplier add service category api") { response in
//            APIServices.shared.getCategoryApi(parameters: nil) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    self?.alertMessage = response?.message ?? ""
                    self?.isLoading = false
                    if let responseData = response?.data {
                        self?.updateCategories(categories: response?.data?.categories ?? [])
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = failureMsg
                    self?.alertMessage = failureMsg
                    self?.isLoading = false
                }
                compilation(false)
            }
        }
    }
    
    func callPortfolioItemsApi(itemID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.getItemsApi(itemID:itemID) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message ?? ""
                    if response?.statusCode == 200 {
                        if let data = response?.data {
                            self?.portfolioItem = data
                            self?.service = data.item_name ?? ""
                            self?.unityMeasureID = Int(data.item_unit != nil ? "\(data.item_unit!)" : "")
                            if let itemUnitID = Int(data.item_unit ?? "") {
                                self?.selectedUnityMeasureIndex = itemUnitID
                                self?.selectedUnityMeasure = (itemUnitID == 0 ? LocalizedText.hourly.localized() : LocalizedText.quantity.localized())
                            }
                            self?.quantity = data.item_quantity != nil ? "\(data.item_quantity!)" : ""
                            self?.price = data.item_price != nil ? "\(data.item_price!)" : ""
                            self?.arrSelectedCategories = data.categories ?? []
                            self?.arrSelectedCategoriesString = (data.categories ?? []).map({ ("\($0.category_name ?? "") | \($0.sub_category_name ?? "")") })
                            
                         
                            
                            if let itemMeasurementID = data.measurement_id {
                                self?.selectedMeasurmentUnitID = itemMeasurementID
                                self?.selectedMeasurmentUnit = data.measurement_title
                            }
                        }
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                }
                compilation(false)
            }

        }
    }
    
    func callPostItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            let params = itemsParams(request: CreateItemsRequest(item_name: service, item_unit: "\(unityMeasureID ?? 0)", item_quantity: Int(quantity), item_price: Double(price) ?? 0, category_sub_category: arrSelectedCategories, measurement_id: selectedMeasurmentUnitID))
            
            APIServices.shared.postUpdateItemsApi(itemID: 0, itemImage: placeholderItem == image ? nil : image,parameters: params) { response in
//            APIServices.shared.postItemsApi(parameters: params) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    self?.alertMessage = response?.message ?? ""
                    self?.isLoading = false
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = failureMsg
                    self?.alertMessage = failureMsg
                    self?.isLoading = false
                }
                compilation(false)
            }
        }
    } 
    
//    func callPostUpdateItemsApi(itemID: Int,compilation: @escaping (_ status: Bool) -> Void) {
//        isLoading = true
//        Task {
//            let params = itemsParams(request: CreateItemsRequest(item_name: service, item_unit: "\(unityMeasureID ?? 0)", item_quantity: Int(quantity), item_price: Int(price) ?? 0, category_sub_category: arrSelectedCategories))
//            APIServices.shared.postUpdateItemsApi(itemID: itemID,parameters: params) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.errorMessage = response?.message ?? ""
//                    self?.alertMessage = response?.message ?? ""
//                    self?.isLoading = false
//                }
//                compilation(response?.statusCode == 200)
//            } failure: { failureMsg in
//                DispatchQueue.main.async { [weak self] in
//                    self?.errorMessage = failureMsg
//                    self?.alertMessage = failureMsg
//                    self?.isLoading = false
//                }
//                compilation(false)
//            }
//        }
//    }
    
    func callPostUpdateItemsApi(itemID: Int,compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            let params = itemsParams(request: CreateItemsRequest(item_name: service, item_unit: "\(unityMeasureID ?? 0)", item_quantity: Int(quantity), item_price: Double(price) ?? 0, category_sub_category: arrSelectedCategories, measurement_id: selectedMeasurmentUnitID))
            APIServices.shared.postUpdateItemsApi(itemID: itemID, itemImage: placeholderItem == image ? nil : image,parameters: params) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    self?.alertMessage = response?.message ?? ""
                    self?.isLoading = false
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = failureMsg
                    self?.alertMessage = failureMsg
                    self?.isLoading = false
                }
                compilation(false)
            }
        }
    }
    
    func getMeasurementUnit(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.getMeasurementUnitsApi() { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    self?.alertMessage = response?.message ?? ""
                    self?.isLoading = false
                    if let data = response?.data {
                        self?.arrMeasurmentUnits = data
                        self?.arrMeasurmentUnitsString = data.map({ ("\($0.title ?? "")") })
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
    
    private func itemsParams(request: CreateItemsRequest) -> [String:Any] {
        var param: [String:Any] = [:]
       
        if let data = request.category_sub_category {
//            var mutableParamArray = NSMutableArray()
//            for i in 0..<(request.category_sub_category ?? []).count {
//                var mutableParamDict = NSMutableDictionary()
//                mutableParamDict.setValue(request.category_sub_category![i].category_id, forKey: "category_id")
//                mutableParamDict.setValue(request.category_sub_category![i].category_name, forKey: "category_name")
//                mutableParamDict.setValue(request.category_sub_category![i].sub_category_id, forKey: "sub_category_id")
//                mutableParamDict.setValue(request.category_sub_category![i].sub_category_name, forKey: "sub_category_name")
//                mutableParamArray.add(mutableParamDict)
//            }
//            param["category_sub_category"] = mutableParamArray
            
            var tempArr = [[String:Any]]()
            for i in 0..<(request.category_sub_category ?? []).count {
                var tempDict = [String:Any]()
                tempDict["category_id"] = request.category_sub_category![i].category_id!
                tempDict["catName"] = request.category_sub_category![i].category_name!
                tempDict["sub_category_id"] = request.category_sub_category![i].sub_category_id!
                tempDict["subCatName"] = request.category_sub_category![i].sub_category_name!
                tempArr.append(tempDict)
            }
            // Convert the array into JSON data
            do {
                let jsonData = try JSONSerialization.data(withJSONObject: tempArr, options: [])
                
                // Convert JSON data into a UTF-8 string
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    print("UTF-8 String: \(jsonString)")
                    param["category_sub_category"] = jsonString
                }
            } catch {
                print("Error serializing JSON: \(error)")
            }
        }
        param["item_name"] = request.item_name ?? ""
        param["item_unit"] = request.item_unit ?? ""
        param["item_quantity"] = request.item_quantity ?? ""
        param["item_price"] = "\(request.item_price ?? 0)"
        param["measurement_id"] = request.measurement_id ?? 0
        return param
    }
    
    func cancelCategoryApi() {
        APIManager.shared.cancelRequest(withRequestId: "supplier add service category api")
    }
    
 
}

extension SupplierAddServiceViewModel {
    
    func removeSelectedCategory(index: Int) {
        if arrSelectedCategories.count > index {
            arrSelectedCategories.remove(at: index)
            arrSelectedCategoriesString.remove(at: index)
        }
    }
    
    func appendSelectedCategory() {
        if selectedCategoryID != nil && selectedCategory != nil && selectedCategoryID != nil && selectedCategoryID != nil {
            let item: PortfolioItemCategories = PortfolioItemCategories(category_id: selectedCategoryID, category_name: selectedCategory, category_icon: nil, sub_category_id: selectedSubCategoryID, sub_category_name: selectedSubCategory)
            arrSelectedCategories.append(item)
            arrSelectedCategoriesString.append("\(selectedCategory ?? "") | \(selectedSubCategory ?? "")")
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
        if let index = arrSelectedCategoriesString.firstIndex(where: { $0 == item }) {
            arrSelectedCategories.remove(at: index)
            arrSelectedCategoriesString.remove(at: index)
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
    
    private func updateMeasurementUnit() {
//        if let subCategory: [SubCategory] = selectionCategories.compactMap({ $0.id == id ? $0.sub_categories : nil }).first {
//            selectionSubCategories = subCategory
//            selectionSubCategoriesString = selectionSubCategories.map({ $0.name ?? ""})
//        }
    }
}

