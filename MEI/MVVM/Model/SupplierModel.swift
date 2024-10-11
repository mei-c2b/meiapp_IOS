//
//  SupplierModel.swift
//  MEI
//
//  Created by Visions  IOS on 11/10/24.
//

import SwiftUI

struct SupplierModel: Codable {
    let supplier_id: Int?
    let first_name, last_name, about, profile_img: String?
    let average_review: Double?
    let min_price, max_price, distance_from_location: Int?
}

