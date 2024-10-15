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
    let user_status: String?
    let status_reason: String?
    let address: String?
    let city: String?
    let apartment_zone: String?
    let additional_direction: String?
    let supplier_image: String?
    let is_customer_profile_completed: Bool?
    let total_average_reviews: Double?
    let min_price: Double?
    let max_price: Double?
    let supplier_nationality_flag: String?
}
