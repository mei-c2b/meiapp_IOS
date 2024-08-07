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
}
