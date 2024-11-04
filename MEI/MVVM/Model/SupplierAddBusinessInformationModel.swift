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
    let organizationID: Int
    let organizationDocumentNumber: String
    let organizationDocumentImg: String?
//    let latitude: Double
//    let longitude: Double
    let status: String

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
    }
}
