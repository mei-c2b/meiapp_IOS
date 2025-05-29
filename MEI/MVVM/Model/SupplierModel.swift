//
//  SupplierModel.swift
//  MEI
//
//  Created by Visions  IOS on 11/10/24.
//

import SwiftUI

struct SupplierModel: Codable {
    let supplier_id, currency_id: Int?
    let first_name, last_name, about, profile_img, currency_code: String?
    let average_review, min_price, max_price, distance_from_location: Double?
    let currency_symbol: String
    let supplier_document_status: String
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.supplier_id = try container.decodeIfPresent(Int.self, forKey: .supplier_id)
        self.currency_id = try container.decodeIfPresent(Int.self, forKey: .currency_id)
        self.first_name = try container.decodeIfPresent(String.self, forKey: .first_name)
        self.last_name = try container.decodeIfPresent(String.self, forKey: .last_name)
        self.about = try container.decodeIfPresent(String.self, forKey: .about)
        self.profile_img = try container.decodeIfPresent(String.self, forKey: .profile_img)
        self.currency_code = try container.decodeIfPresent(String.self, forKey: .currency_code)
        self.currency_symbol = try container.decodeIfPresent(String.self, forKey: .currency_symbol) ?? ""
        self.average_review = try container.decodeIfPresent(Double.self, forKey: .average_review)
        self.min_price = try Double(container.decodeIfPresent(String.self, forKey: .min_price) ?? "")
        self.max_price = try Double(container.decodeIfPresent(String.self, forKey: .max_price) ?? "")
        self.distance_from_location = try container.decodeIfPresent(Double.self, forKey: .distance_from_location)
        self.supplier_document_status = try container.decodeIfPresent(String.self, forKey: .supplier_document_status) ?? ""
    }
}
