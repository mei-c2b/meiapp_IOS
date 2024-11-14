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
    let nationalities: [Country]?
    
    init(id: Int?, region_name: String?, description: String?, countries: [Country]?) {
        self.id = id
        self.region_name = region_name
        self.description = description
//        self.countries = countries
        self.nationalities = countries
    }
}

struct Country: Codable {
    let id: Int?
    let country_name: String?
    let country_code: String?
}

struct Organization: Codable {
    let id: Int?
    let org_name: String?
}

struct DocumentTypeNew: Codable {
    let id: Int?
    let title: String?
    let is_active: Bool?
}

struct PersonalizeInfo: Codable {
    let information: String?
    let countryID, documentTypeID: Int
    let documentNumber: String
    let documentImg: String?
    let organizationID: Int?
    let organizationDocumentNumber: String?
    let organizationDocumentImg: String?
//    let latitude: Double
//    let longitude: Double
    let status: String
    let nationalityID: Int?

    enum CodingKeys: String, CodingKey {
        case information
        case countryID = "country_id"
        case documentTypeID = "document_type_id"
        case documentNumber = "document_number"
        case documentImg = "document_img"
        case organizationID = "organization_id"
        case organizationDocumentNumber = "organization_document_number"
        case organizationDocumentImg = "organization_document_img"
//        case latitude = "latitude"
//        case longitude = "longitude"
        case status
        case nationalityID = "nationality_id"
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.information = try container.decodeIfPresent(String.self, forKey: .information)
        self.countryID = try container.decode(Int.self, forKey: .countryID)
        self.documentTypeID = try container.decode(Int.self, forKey: .documentTypeID)
        self.documentNumber = try container.decode(String.self, forKey: .documentNumber)
        self.documentImg = try container.decodeIfPresent(String.self, forKey: .documentImg)
        self.organizationID = try container.decode(Int?.self, forKey: .organizationID)
        self.organizationDocumentNumber = try container.decode(String.self, forKey: .organizationDocumentNumber)
        self.organizationDocumentImg = try container.decodeIfPresent(String.self, forKey: .organizationDocumentImg)
        self.status = try container.decode(String.self, forKey: .status)
        if container.contains(.nationalityID) {
            self.nationalityID = try container.decode(Int.self, forKey: .nationalityID)
        } else {
            self.nationalityID = nil
        }
    }
}


