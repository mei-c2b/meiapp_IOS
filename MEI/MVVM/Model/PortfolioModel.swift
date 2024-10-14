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
    
    var selectedItem: String?
    var showDropDown: Bool
    var selectedIndex: Int?
}

struct PortfolioItemCategories: Codable {
    let category_id: Int?
    let category_name: String?
    let category_icon: String?
    let sub_category_id: Int?
    let sub_category_name: String?
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.category_id = try container.decodeIfPresent(Int.self, forKey: .category_id)
        self.category_name = try container.decodeIfPresent(String.self, forKey: .category_name)
        self.category_icon = try container.decodeIfPresent(String.self, forKey: .category_icon)
        self.sub_category_id = try container.decodeIfPresent(Int.self, forKey: .sub_category_id)
        self.sub_category_name = try container.decodeIfPresent(String.self, forKey: .sub_category_name)
//        self.selectedItem = ""
//        self.showDropDown = false
//        self.selectedIndex = nil
    }
}
