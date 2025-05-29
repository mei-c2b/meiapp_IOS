//
//  SupplierAddBusinessInformationModel.swift
//  MEI
//
//  Created by Visions  IOS on 03/10/24.
//

import Foundation


struct Region: Codable {
    let id: Int?
    let region_name: String?
    let description: String?
    var nationalities: [Country]?
    //Custom Keys
    var totalCountryCount: Int
    var isSelected: Bool
    
    init(id: Int?, region_name: String?, description: String?, countries: [Country]?) {
        self.id = id
        self.region_name = region_name
        self.description = description
//        self.countries = countries
        self.nationalities = countries
        self.totalCountryCount = 0
        self.isSelected = false
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.region_name = try container.decodeIfPresent(String.self, forKey: .region_name)
        self.description = try container.decodeIfPresent(String.self, forKey: .description)
        self.nationalities = try container.decodeIfPresent([Country].self, forKey: .nationalities)
        self.totalCountryCount = 0
        self.isSelected = false
    }
}

struct Country: Codable {
    let id: Int?
    let country_name: String?
    let country_code: String?
    //Custom Keys
    var isSelected: Bool
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.country_name = try container.decodeIfPresent(String.self, forKey: .country_name)
        self.country_code = try container.decodeIfPresent(String.self, forKey: .country_code)
        self.isSelected = false
    }
    
    init(from country: Country) {
        self.id = country.id
        self.country_name = country.country_name
        self.country_code = country.country_code
        self.isSelected = country.isSelected
    }
}

struct Organization: Codable {
    let id: Int?
    let org_name: String?
    let has_document: Bool
}

struct DocumentTypeNew: Codable {
    let id: Int?
    let title: String?
    let is_active: Bool?
}

struct PersonalizeInfo: Codable {
    let information: String?
    let countryID: Int
//    let documentTypeID: Int
//    let documentNumber: String
//    let documentImg: String?
    let organizationID: Int?
    let organizationDocumentNumber: String?
    let organizationDocumentImg: String?
//    let latitude: Double
//    let longitude: Double
    let status: String
    let nationalityID: Int?
//    let document_verification_status: Bool
//    let document_verification_reason: Bool
    let hasDocument: Bool
//    let responsible_person_name: String
//    let responsible_person_email: String
    let hasDirectAccess: Bool
    
    
//    "country_id" = 3;
//    "document_img" = "<null>";
//    "document_number" = "<null>";
//    "document_type_id" = "<null>";
//    information = "<null>";
//    "nationality_id" = "<null>";
//    "organization_document_img" = "<null>";
//    "organization_document_number" = "<null>";
//    "organization_id" = "<null>";
//    status = Incomplete;

    enum CodingKeys: String, CodingKey {
        case information
        case countryID = "country_id"
//        case documentTypeID = "document_type_id"
//        case documentNumber = "document_number"
//        case documentImg = "document_img"
        case organizationID = "organization_id"
        case organizationDocumentNumber = "organization_document_number"
        case organizationDocumentImg = "organization_document_img"
//        case latitude = "latitude"
//        case longitude = "longitude"
        case status
        case nationalityID = "nationality_id"
//        case documentVerificationStatus = "document_verification_status"
//        case documentVerificationReason = "document_verification_reason"
        case hasDocument = "has_document"
//        case responsiblePersonName = "responsible_person_name"
//        case responsiblePersonEmail = "responsible_person_email"
        case hasDirectAccess = "has_direct_access"
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.information = try container.decodeIfPresent(String?.self, forKey: .information) ?? ""
        self.countryID = try container.decode(Int.self, forKey: .countryID)
//        self.documentTypeID = try container.decode(Int?.self, forKey: .documentTypeID) ?? -1
//        self.documentNumber = try container.decode(String?.self, forKey: .documentNumber) ?? ""
//        self.documentImg = try container.decodeIfPresent(String?.self, forKey: .documentImg) ?? ""
        self.organizationID = try container.decode(Int?.self, forKey: .organizationID)
        self.organizationDocumentNumber = try container.decode(String?.self, forKey: .organizationDocumentNumber)
        self.organizationDocumentImg = try container.decodeIfPresent(String?.self, forKey: .organizationDocumentImg) ?? ""
        self.status = try container.decode(String.self, forKey: .status)
        if container.contains(.nationalityID) {
            self.nationalityID = try container.decode(Int?.self, forKey: .nationalityID)
        } else {
            self.nationalityID = nil
        }
        if container.contains(.hasDocument) {
            self.hasDocument = try container.decode(Bool.self, forKey: .hasDocument)
        } else {
            self.hasDocument = false
        }
        self.hasDirectAccess = try container.decode(Bool.self, forKey: .hasDirectAccess)
    }
}


