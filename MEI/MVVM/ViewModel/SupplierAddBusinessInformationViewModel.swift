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
    @Published var selectedDocument: UIImage? = nil
    @Published var organization: String?
    @Published var organizationIndex: Int?
    @Published var organizationDocNumber: String = ""
    @Published var organizationDocument: String = ""
    @Published var selectedOrganizationDocument: UIImage? = nil
    
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @Published var alertMessage: String?

    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    
    @Published var selectionNationalityString: [String] = []
    @Published var selectionNationality: [Country] = []
    
    @Published var selectionOrganizationString: [String] = []
    @Published var selectionOrganization: [Organization] = []
    
    @Published var selectionDocumentTypeString: [String] = []
    @Published var selectionDocumentType: [DocumentTypeNew] = []

 
    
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
    
    func callCountriesApi(compilation: @escaping (_ status: Bool) -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callCountriesApi(parameters: nil) { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self.selectionNationality = response?.data ?? []
                        self.selectionNationalityString = self.selectionNationality.map({ $0.country_name ?? ""})
                        print("selectionNationalityString: \(self.selectionNationalityString)")
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                    compilation(false)
                }
            }
        }
    }
    
    func callOrganizationsApi(compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callOrganizationsApi(country_id: (nationalityIndex != nil) ? (selectionNationality[nationalityIndex!].id ?? -1) : -1, parameters: nil) { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self.selectionOrganization = response?.data ?? []
                        self.selectionOrganizationString = self.selectionOrganization.map({ $0.org_name ?? ""})
                        print("selectionOrganizationString: \(self.selectionOrganizationString)")
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                    compilation(false)
                }
            }
        }
    }
    
    func callDocumentTypeApi(compilation: @escaping (_ status: Bool) -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callDocumentTypesApi(parameters: nil) { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self.selectionDocumentType = response?.data ?? []
                        self.selectionDocumentTypeString = self.selectionDocumentType.map({ $0.title ?? ""})
                        print("selectionDocumentTypeString: \(self.selectionDocumentTypeString)")
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                    compilation(false)
                }
            }
        }
    }
}
