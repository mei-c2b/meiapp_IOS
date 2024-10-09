//
//  AccountModel.swift
//  MEI
//
//  Created by Visions  IOS on 09/10/24.
//

import Foundation

struct UserInfoModel: Codable {
    let first_name: String?
    let last_name: String?
    let about: String?
    let supplier_status: String?
    let is_supplier: Bool?
    let total_items: Int?
    let total_review_as_customer: Int?
    let total_review_as_supplier: Int?
    let portfolio_items: [PortfolioItem]?
    let review_as_supplier: [Review]?
    let review_as_customer: [Review]?
    let supplier_schedules: [SchedulesDataModel]?
}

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
