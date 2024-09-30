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

    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    
    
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
    
    
    func validate() -> Bool {
        var isValid: Bool = false
        if information.isEmpty {
            focusedField = .informationField
            alertMessage = LocalizedAlertText.add_something_about_you_and_your_experience
        } else if (nationality ?? "").isEmpty {
            focusedField = .nationalityField
            alertMessage = LocalizedAlertText.please_select_your_nationality
        } else if (documentType ?? "").isEmpty {
            focusedField = .documentTypeField
            alertMessage = LocalizedAlertText.please_select_your_document_type
        } else if documentNumber.isEmpty {
            focusedField = .documentNumberField
            alertMessage = LocalizedAlertText.please_enter_your_document_number
        } else if document.isEmpty {
            focusedField = .documentField
            alertMessage = LocalizedAlertText.please_upload_your_document
        } else if (organization ?? "").isEmpty {
            focusedField = .organizationField
            alertMessage = LocalizedAlertText.please_select_your_organization
        } else if organizationDocNumber.isEmpty {
            focusedField = .organizationDocNumberField
            alertMessage = LocalizedAlertText.please_enter_your_organization_doc_number
        } else if organizationDocument.isEmpty {
            focusedField = .organizationDocumentField
            alertMessage = LocalizedAlertText.please_upload_your_organization_document
        } else {
            isValid = true
        }
        return isValid
    }
    
    func callSupplierAddInformationApi(compilation: @escaping (_ status: Bool) -> Void) {
        compilation(true)
    }
}
