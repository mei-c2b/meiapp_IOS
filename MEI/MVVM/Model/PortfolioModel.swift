//
//  PortfolioModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation

struct PortfolioItem: Codable {
    let id: Int?
    let currency_id: Int?
    let supplier_id: Int?
    let item_name: String?
    let item_unit: String?
    let item_quantity: Int?
    let item_price: Double?
    let status: String?
    let categories: [PortfolioItemCategories]?
}

struct PortfolioItemCategories: Codable {
    let category_id: Int?
    let category_name: String?
    let category_icon: String?
    let sub_category_id: Int?
    let sub_category_name: String?
}
