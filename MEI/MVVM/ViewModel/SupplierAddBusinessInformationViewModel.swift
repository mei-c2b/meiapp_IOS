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
    @Published var selectedDocumentUrl: URL? = nil
    @Published var organization: String?
    @Published var organizationIndex: Int?
    @Published var organizationId: Int?
   
    @Published var organizationDocNumber: String = ""
    // use for show selected organization document
    @Published var organizationDocument: String = "" //organization document
    @Published var selectedOrganizationDocument: UIImage? = nil //organization document
    @Published var selectedOrganizationDocumentURL: URL? = nil //organization document
    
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

    @Published var documentStatus: String = ""
    @Published var userPersonalizeInfo: PersonalizeInfo?
    
    @Published var hasDocument: Bool = true // used for enable/disable userintrection orgDoc fields
    @Published var hasDirectAccess: Bool = false // used for enable/disable userintrection : org, orgDocNo and orgDoc fields
    
    @Published var userIntrectionOrg: Bool = true
    @Published var userIntrectionOrgDoc: Bool = false
    @Published var userIntrectionOrgDocNo: Bool = false
    
    func validate() -> Bool {
        var isValid: Bool = false
//        if information.isEmpty {
//            focusedField = .informationField
//            alertMessage = LocalizedAlertText.add_something_about_you_and_your_experience.localized()
//        } else 
        if (nationality ?? "").isEmpty {
            focusedField = .nationalityField
            alertMessage = LocalizedAlertText.please_select_your_nationality.localized()
//        } else if (documentType ?? "").isEmpty {
//            focusedField = .documentTypeField
//            alertMessage = LocalizedAlertText.please_select_your_document_type.localized()
//        } else if documentNumber.isEmpty {
//            focusedField = .documentNumberField
//            alertMessage = LocalizedAlertText.please_enter_your_document_number.localized()
//        } else if document.isEmpty {
//            focusedField = .documentField
//            alertMessage = LocalizedAlertText.please_upload_your_document.localized()
//        } else if (organization ?? "").isEmpty {
//            focusedField = .organizationField
//            alertMessage = LocalizedAlertText.please_select_your_organization.localized()
//        } else if organizationDocNumber.isEmpty {
//            focusedField = .organizationDocNumberField
//            alertMessage = LocalizedAlertText.please_enter_your_organization_doc_number.localized()
//        } else if organizationDocument.isEmpty {
//            focusedField = .organizationDocumentField
//            alertMessage = LocalizedAlertText.please_upload_your_organization_document.localized()
            
        } else if (organizationDocument.isEmpty && organizationDocNumber.isEmpty && ((organization ?? "").isEmpty == false && (organization ?? "").lowercased() == "none")) == false && ((organizationDocument.isEmpty && hasDocument == true) || organizationDocNumber.isEmpty || ((organization ?? "").isEmpty == false && (organization ?? "").lowercased() == "none")) {
            if organizationDocNumber.isEmpty {
                focusedField = .organizationDocNumberField
                alertMessage = LocalizedAlertText.please_enter_your_organization_identification_number.localized()
            } else {
                focusedField = .organizationDocumentField
//                alertMessage = LocalizedAlertText.please_provide_the_organization_member_id_and_card_or_clean_the_organization_field.localized()
                alertMessage = LocalizedAlertText.please_provide_the_organization_identification_document.localized()
            }
        } else {
            isValid = true
        }
        return isValid
    }
    
//    private func userPersonalizeInfoChanged() -> Bool {
//        var isChanged: Bool = true
//        if (userPersonalizeInfo?.information ?? "") != information {
//            
//        } else if (userPersonalizeInfo?.documentNumber ?? "") != documentNumber {
//
//        } else if (userPersonalizeInfo?.organizationDocumentNumber ?? "") != organizationDocNumber {
//            
//        }
//        self?.updateNationality(id: responseData.countryID)
//        self?.updateDocument(id: responseData.documentTypeID)
//        self?.updateDocument(endUrl: responseData.documentImg)
//        self?.updateOrganization(id: responseData.organizationID)
//        self?.updateOrganizationDocument(endUrl: responseData.organizationDocumentImg)
//        self?.documentStatus = !(responseData.status == "Incomplete")
//        
//        return isChanged
//    }
    
    func callSupplierAddInformationApi(compilation: @escaping (_ status: Bool) -> Void) {
        callPersonalizeInfoApi { status in
            DispatchQueue.main.async {
                compilation(status)
            }
        }
    }

//    func callCountriesApi(compilation: @escaping (_ status: Bool) -> Void) { //used before for nationality drop down
//        self.isLoading = true
//        Task {
//            APIServices.shared.callCountriesApi(parameters: nil) { response in
//                DispatchQueue.main.async {
//                    self.isLoading = false
//                    self.errorMessage = response?.message
//                    self.alertMessage = response?.message
//                    if response?.statusCode == 200 {
//                        self.selectionNationality = response?.data ?? []
//                        self.selectionNationalityString = self.selectionNationality.map({ $0.country_name ?? ""})
//                        print("selectionNationalityString: \(self.selectionNationalityString)")
//                    }
//                }
//                compilation(response?.statusCode == 200)
//            } failure: { error in
//                DispatchQueue.main.async {
//                    self.isLoading = false
//                    self.errorMessage = error
//                    self.alertMessage = error
//                }
//                compilation(false)
//            }
//        }
//    }
    
    func callNationalitiesApi(compilation: @escaping (_ status: Bool) -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callNationalitiesApi(parameters: nil) { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    self.alertMessage = response?.message
                    if response?.statusCode == 200 {
                        self.selectionNationality = response?.data ?? []
                        self.selectionNationalityString = self.selectionNationality.map({ $0.country_name ?? ""})
                        print("selectionNationalityString: \(self.selectionNationalityString)")
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                    self.alertMessage = error
                }
                compilation(false)
            }
        }
    }
    
//    func callOrganizationsApi(previousSelectedID: Int? = nil, compilation: @escaping (_ status: Bool)  -> Void) {
//        self.isLoading = true
//        Task {
//            APIServices.shared.callOrganizationsApi(country_id: (nationalityIndex != nil) ? (selectionNationality[nationalityIndex!].id ?? -1) : -1, parameters: nil) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = response?.message
//                    self?.alertMessage = response?.message
//                    if response?.statusCode == 200 {
//                        self?.selectionOrganization = response?.data ?? []
//                        self?.selectionOrganizationString = (self?.selectionOrganization ?? []).map({ $0.org_name ?? ""})
//                        if let index = self?.nationalityIndex {
////                            if (self?.selectionOrganization ?? []).count > index {
////                                self?.updateOrganization(id: (self?.selectionOrganization ?? [])[index].id ?? -1)
////                            }
//                            if let id = previousSelectedID {
//                                self?.updateOrganization(id: id)
//                            }
//                        }
//                        print("selectionOrganizationString: \(self?.selectionOrganizationString)")
//                    }
//                }
//                compilation(response?.statusCode == 200)
//            } failure: { error in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = error
//                    self?.alertMessage = error
//                }
//                compilation(false)
//            }
//        }
//    }
    
    func callOrganizationsApi(countryName: String, previousSelectedID: Int? = nil, compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callOrganizationsApi(country_name: countryName, parameters: nil) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    self?.alertMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.selectionOrganization = response?.data ?? []
                        self?.selectionOrganizationString = (self?.selectionOrganization ?? []).map({ $0.org_name ?? ""})
                        if (self?.nationalityIndex) != nil {
//                            if (self?.selectionOrganization ?? []).count > index {
//                                self?.updateOrganization(id: (self?.selectionOrganization ?? [])[index].id ?? -1)
//                            }
                            if let id = previousSelectedID {
                                self?.updateOrganization(id: id)
                            }
                        } else {
                            if self?.hasDirectAccess == true {
                                if let id = previousSelectedID {
                                    self?.updateOrganization(id: id)
                                }
                            }
                        }
                        if previousSelectedID == nil && (self?.selectionOrganization.count ?? 0) > 0 { // case for organization_id null value
                            self?.organization = self?.selectionOrganization[0].org_name;
                            self?.organizationIndex = self?.selectionOrganization[0].id;
                            self?.hasDocument = self?.selectionOrganization[0].has_document ?? false
                        }
                        print("selectionOrganizationString: \(self?.selectionOrganizationString ?? [])")
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = error
//                    self?.alertMessage = error
//                }
                compilation(false)
            }
        }
    }
    
//    func callDocumentTypeApi(compilation: @escaping (_ status: Bool) -> Void) {
//        self.isLoading = true
//        Task {
//            APIServices.shared.callDocumentTypesApi(parameters: nil) { response in
//                DispatchQueue.main.async {
//                    self.isLoading = false
//                    self.errorMessage = response?.message
//                    self.alertMessage = response?.message
//                    if response?.statusCode == 200 {
//                        self.selectionDocumentType = response?.data ?? []
//                        self.selectionDocumentTypeString = self.selectionDocumentType.map({ $0.title ?? ""})
//                        print("selectionDocumentTypeString: \(self.selectionDocumentTypeString)")
//                    }
//                }
//                compilation(response?.statusCode == 200)
//            } failure: { error in
//                DispatchQueue.main.async {
//                    self.isLoading = false
//                    self.errorMessage = error
//                    self.alertMessage = error
//                }
//                compilation(false)
//            }
//        }
//    }
    
    private func docfiles() -> [String: Any] {
        var docFiles = [String: Any]()
//        if selectedDocumentUrl == nil {
            if selectedDocument != nil {
                    docFiles["document_img"] = selectedDocument!
            }
//        docFiles["document_img"] = UIImage(named: "placeholder_image")
//        }
//        if selectedOrganizationDocumentURL == nil {
            if selectedOrganizationDocument != nil {
                docFiles["organization_document_img"] = selectedOrganizationDocument!
            }
//            docFiles["organization_document_img"] = UIImage(named: "placeholder_image")
//        }
        return docFiles
    }
    
    private func callPersonalizeInfoApi(compilation: @escaping (_ status: Bool) -> Void) {
        self.isLoading = true
        var nationalityID = 0
        var documentTypeID = 0
        var organizationID = 0
        if let index = nationalityIndex {
            nationalityID = selectionNationality[index].id ?? 0
        }
        if let index = documentTypeIndex {
            documentTypeID = selectionDocumentType[index].id ?? 0
        }
        if let index = organizationIndex {
            organizationID = selectionOrganization[index].id ?? 0
        }
        let requestDict = personalizeInfoParams(request: CreatePersonalizeInfoRequest(information: self.information, nationality_id: nationalityID, document_type_id: documentTypeID, document_number: documentNumber, organization_id: organizationID, organization_document_number: organizationDocNumber, remove_org_doc: organizationDocument.isEmpty))
        let docFiles: [String: Any] = docfiles()
        
        Task {
            APIServices.shared.callPersonalizeInfoApi(files: docFiles, parameters: requestDict) { response in                DispatchQueue.main.async {
                    self.isLoading = false
                    self.alertMessage = response?.message
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        print("RESPONSE response \(response)")
//                        self.selectionDocumentType = response?.data ?? []
                        self.hasDirectAccess = response?.data?.hasDirectAccess ?? self.hasDirectAccess
                    }
                    compilation(response?.statusCode == 200)
                }
               
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.alertMessage = error
                    self.errorMessage = error
                    compilation(false)
                }
            }
        }
    }
    
    private func personalizeInfoParams(request: CreatePersonalizeInfoRequest) -> [String:Any] {
        var param: [String:Any] = [:]
        param["information"] = request.information
        param["nationality_id"] = request.nationality_id
//        param["document_type_id"] = request.document_type_id
//        param["document_number"] = request.document_number
        param["organization_id"] = "\(request.organization_id)"
        param["organization_document_number"] = request.organization_document_number
        param["remove_org_doc"] = request.remove_org_doc
        return param
    }
    
    
    func callPersonalizeUserInfoApi(compilation: @escaping (_ status: Bool) -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callPersonalizeUserInfoApi { response in
                
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    self?.alertMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.userPersonalizeInfo = response?.data
                        if let responseData = response?.data {
                            self?.information = responseData.information ?? ""
                            if let nationalityID = responseData.nationalityID {
                                self?.updateNationality(id: nationalityID)
                            }
//                            self?.updateDocument(id: responseData.documentTypeID)
//                            self?.documentNumber = responseData.documentNumber
//                            self?.updateDocument(endUrl: responseData.documentImg)
                            if let organizationID = responseData.organizationID {
                                self?.updateOrganization(id: organizationID)
                            }
                            if let organizationDocumentNumber = responseData.organizationDocumentNumber {
                                self?.organizationDocNumber = organizationDocumentNumber
                            }
                            self?.updateOrganizationDocument(endUrl: responseData.organizationDocumentImg)
                            self?.documentStatus = responseData.status
                            self?.hasDocument = responseData.hasDocument
                            self?.hasDirectAccess = responseData.hasDirectAccess
                            print("access coming from api \(responseData.hasDirectAccess)")
                        }
                    }
                    compilation(response?.statusCode == 200)
                }
               
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.alertMessage = error
                    compilation(false)
                }
            }
        }
    }
    
    func getDocumentStatus() -> String {
        if documentStatus == PersonalizeDocumentStatus.incomplete.rawValue {
            LocalizedText.incomplete_document_approval.localized()
        } else if documentStatus == PersonalizeDocumentStatus.pending.rawValue  {
            LocalizedText.documents_approval_pending.localized()
//        } else if documentStatus == PersonalizeDocumentStatus.complete.rawValue  {
//            LocalizedText.documents_approved.localized()
        } else if documentStatus == PersonalizeDocumentStatus.approved.rawValue  {
            LocalizedText.documents_approved.localized()
        } else {
            LocalizedText.documents_approved.localized()
        }
    }
    
    func clearOrganization() {
        self.selectionOrganization = []
        self.selectionOrganizationString = []
        self.organization = ""
        self.organizationIndex = nil
    }
    
//    private func updateDocument(endUrl: String? = nil) {
//        
//        if endUrl?.isEmpty == false {
//            selectedDocumentUrl = URL(string: ServerURL.imageUrl + endUrl!)
//        }
//        
//        if let image = selectedDocument {
//            document = "DOC001"
//        } else if let url = selectedDocumentUrl {
//            document = String(url.absoluteString.split(separator: "/").last ?? "")
//        } else {
//            document = ""
//        }
//    }
    
    private func updateOrganizationDocument(endUrl: String? = nil) {
        
        if endUrl?.isEmpty == false {
            selectedOrganizationDocumentURL = URL(string: ServerURL.imageUrl + endUrl!)
        }
        
        if selectedOrganizationDocument != nil {
            organizationDocument = "ORGDOC001"
        } else if let url = selectedOrganizationDocumentURL {
            organizationDocument = String(url.absoluteString.split(separator: "/").last ?? "")
        } else {
            organizationDocument = ""
        }
    }
    
    private func updateNationality(id: Int) {
        if (nationality ?? "").isEmpty && selectionNationality.count > 0 {
            if let index: Int = selectionNationality.firstIndex(where: ({ $0.id == id })) {
                nationality = selectionNationality[index].country_name
                nationalityIndex = index
            }
        }
    }
    
//    private func updateDocument(id: Int) {
//        if (documentType ?? "").isEmpty && selectionDocumentType.count > 0 {
//            if let index: Int = selectionDocumentType.firstIndex(where: ({ $0.id == id })) {
//                documentType = selectionDocumentType[index].title
//                documentTypeIndex = index
//            }
//        }
//    }
    
    private func updateOrganization(id: Int) {
        organizationId = id
        if (organization ?? "").isEmpty && selectionOrganization.count > 0 {
            if let index: Int = selectionOrganization.firstIndex(where: ({ $0.id == id })) {
                organization = selectionOrganization[index].org_name
                organizationIndex = index
            }
        }
    }
    
}
