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
    let item_price: Int?
    let item_quantity: Int?
    let item_unit: String?
    let status: String?
    let supplier_id: Int?
    let categories: [SupplierCategorySubCategory]?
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






