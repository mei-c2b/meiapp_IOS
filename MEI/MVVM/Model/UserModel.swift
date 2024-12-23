//
//  UserModel.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import Foundation

struct User: Codable {
//    let id: Int?
    let first_name: String?
    let last_name: String?
    let address: String?
    let gender: String?
    let company_name: String?
    let city: String?
    let apartment_zone: String?
    let additional_direction: String?
    let profile_img: String?
    let latitude: String?
    let longitude: String?
    let address_country: String?
    let currency: Currency?
}

struct Currency: Codable {
    let id: Int?
    let code: String?
    let symbol: String?
}

struct UserDocumentApprovalStatus: Codable {
    let status: String
    let status_reason: String
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decode(String?.self, forKey: .status) ?? ""
        self.status_reason = try container.decode(String?.self, forKey: .status_reason) ?? ""
    }
}
