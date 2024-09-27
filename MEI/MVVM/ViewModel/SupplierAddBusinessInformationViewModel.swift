//
//  SupplierAddBusinessInformationViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 19/07/24.
//

import Foundation
import SwiftUI

class SupplierAddBusinessInformationViewModel: ObservableObject {
    @Published var information: String = ""
    @Published var nationality: String?
    @Published var nationalityIndex: Int?
    @Published var documentType: String?
    @Published var documentTypeIndex: Int?
    @Published var documentNumber: String = ""
    @Published var document: String = ""
    @Published var organization: String?
    @Published var organizationIndex: Int?
    @Published var organizationDocNumber: String = ""
    @Published var organizationDocument: String = ""
    
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @Published var alertMessage: String?
    
    
    var selectionNationality = [
           "United State",
           "Germany",
           "Spain",
           "India",
       ]
    
    var selectionDocumentType = [
           "Passport",
           "Id Card",
           "Pan Card",
           "Birth Certificate",
           "Driving Licence"
       ]
  
    var selectionOrganization = [
           "Private",
           "Goverment",
           "Private Limited",
       ]
    
    
//    func validate() -> Bool {
//        var isValid: Bool = false
//        if firstName.isEmpty {
//            focusedField = .firstNameField
//            alertMessage = LocalizedAlertText.please_enter_your_first_name
//        } else if lastName.isEmpty {
//            focusedField = .lastNameField
//            alertMessage = LocalizedAlertText.please_enter_your_last_name
//        } else if companyName.isEmpty {
//            focusedField = .companyNameField
//            alertMessage = LocalizedAlertText.please_enter_your_company_name
//        } else if address.isEmpty {
//            focusedField = .addressField
//            alertMessage = LocalizedAlertText.please_select_your_address
//        } else if apartmentzone.isEmpty {
//            focusedField = .apartmentzoneField
//            alertMessage = LocalizedAlertText.please_enter_your_apartmentzone_name
//        } else if additionalDirection.isEmpty {
//            focusedField = .additionalDirectionField
//            alertMessage = LocalizedAlertText.please_enter_your_additional_direction
//        } else if city.isEmpty {
//            focusedField = .lastNameField
//            alertMessage = LocalizedAlertText.please_enter_your_city_name
//        } else {
//            isValid = true
//        }
//        return isValid
//    }
    
    func callSupplierAddInformationApi(compilation: @escaping (_ status: Bool) -> Void) {
        compilation(true)
    }
}
