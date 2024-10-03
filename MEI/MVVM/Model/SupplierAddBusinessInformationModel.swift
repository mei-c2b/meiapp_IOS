//
//  SupplierAddBusinessInformationModel.swift
//  MEI
//
//  Created by Visions  IOS on 03/10/24.
//

import Foundation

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

 
//let address: String?
//let gender: String?
//let company_name: String?
//let city: String?
//let apartment_zone: String?
//let additional_direction: String?
//let profile_img: String?
