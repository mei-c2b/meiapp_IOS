//
//  PortfolioModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation


struct SupplierService: Codable {
    let currency_id: Int?
    let id: Int?
    let item_name: String?
//    let item_price: Int? //old used by backend
    let item_price: Double?
    let item_quantity: Int?
    let item_unit: String?
    let status: String?
    let supplier_id: Int?
    let categories: [SupplierCategorySubCategory]?
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.currency_id = try container.decodeIfPresent(Int.self, forKey: .currency_id)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.item_name = try container.decodeIfPresent(String.self, forKey: .item_name)
//        self.item_price = try container.decodeIfPresent(Int.self, forKey: .item_price)
        self.item_price = try container.decodeIfPresent(Double.self, forKey: .item_price)
        self.item_quantity = try container.decodeIfPresent(Int.self, forKey: .item_quantity)
        self.item_unit = try container.decodeIfPresent(String.self, forKey: .item_unit)
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.supplier_id = try container.decodeIfPresent(Int.self, forKey: .supplier_id)
        self.categories = try container.decodeIfPresent([SupplierCategorySubCategory].self, forKey: .categories)
    }
}


struct SupplierCategorySubCategory: Codable {
//    let category_icon: String?//not in use
    let category_id: Int?
    let category_name: String?
    let sub_category_id: Int?
    let sub_category_name: String?
}
 
struct ServiceCategory: Codable {
    let id: Int?
    let category_name: String?
    let sub_categories: [ServiceSubCategory]?
    
//    init(id: String, category_name: String, sub_categories: [ServiceSubCategory]) {
//        self.id = id
//        self.category_name = category_name
//        self.sub_categories = sub_categories
//    }
}

struct ServiceSubCategory: Codable  {
    let id: Int?
    let sub_category_name: String?
}






