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
    
    let currency_code: String?
    let currency_id: Int?
    let currency_symbol: String?
    let customer_image: String?
    let customer_nationality_flag: String?
    let latitude: Double?
    let longitude: Double?
    let supplier_user_id: Int?
    let supplier_user_status: String?
    let supplier_user_status_reason: String?
    let company_name: String?
    let faq: String?
    let privacy_policy: String?
    let share_link: String?
    let terms_and_condition: String?
    let booking_address_response: BookingAddress?
    let state: String?
    let district: String?
    let address_country: String?
    let is_user_profile_complete: Bool?
    let user_document_status: String?
    let supplier_user_document_status: String?
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.first_name = try container.decodeIfPresent(String.self, forKey: .first_name)
        self.last_name = try container.decodeIfPresent(String.self, forKey: .last_name)
        self.about = try container.decodeIfPresent(String.self, forKey: .about)
        self.supplier_status = try container.decodeIfPresent(String.self, forKey: .supplier_status)
        self.is_supplier = try container.decodeIfPresent(Bool.self, forKey: .is_supplier)
        self.total_items = try container.decodeIfPresent(Int.self, forKey: .total_items)
        self.total_review_as_customer = try container.decodeIfPresent(Int.self, forKey: .total_review_as_customer)
        self.total_review_as_supplier = try container.decodeIfPresent(Int.self, forKey: .total_review_as_supplier)
        self.portfolio_items = try container.decodeIfPresent([PortfolioItem].self, forKey: .portfolio_items)
        self.review_as_supplier = try container.decodeIfPresent([Review].self, forKey: .review_as_supplier)
        self.review_as_customer = try container.decodeIfPresent([Review].self, forKey: .review_as_customer)
        self.supplier_schedules = try container.decodeIfPresent([SchedulesDataModel].self, forKey: .supplier_schedules)
        self.user_status = try container.decodeIfPresent(String.self, forKey: .user_status)
        self.status_reason = try container.decodeIfPresent(String.self, forKey: .status_reason)
        self.address = try container.decodeIfPresent(String.self, forKey: .address)
        self.city = try container.decodeIfPresent(String.self, forKey: .city)
        self.apartment_zone = try container.decodeIfPresent(String.self, forKey: .apartment_zone)
        self.additional_direction = try container.decodeIfPresent(String.self, forKey: .additional_direction)
        self.supplier_image = try container.decodeIfPresent(String.self, forKey: .supplier_image)
        self.is_customer_profile_completed = try container.decodeIfPresent(Bool.self, forKey: .is_customer_profile_completed)
        self.total_average_reviews = try container.decodeIfPresent(Double.self, forKey: .total_average_reviews)
//        self.min_price = try container.decodeIfPresent(Double.self, forKey: .min_price)
//        self.max_price = try container.decodeIfPresent(Double.self, forKey: .max_price)
        self.min_price = try Double(container.decodeIfPresent(String.self, forKey: .min_price) ?? "")
        self.max_price = try Double(container.decodeIfPresent(String.self, forKey: .max_price) ?? "")
        self.supplier_nationality_flag = try container.decodeIfPresent(String.self, forKey: .supplier_nationality_flag)
        
        self.currency_code = try container.decodeIfPresent(String.self, forKey: .currency_code)
        self.currency_id = try container.decodeIfPresent(Int.self, forKey: .currency_id)
        self.currency_symbol = try container.decodeIfPresent(String.self, forKey: .currency_symbol)
        self.customer_image = try container.decodeIfPresent(String.self, forKey: .customer_image)
        self.customer_nationality_flag = try container.decodeIfPresent(String.self, forKey: .customer_nationality_flag)
        self.latitude = try Double(container.decodeIfPresent(String.self, forKey: .latitude) ?? "")
        self.longitude = try Double(container.decodeIfPresent(String.self, forKey: .longitude) ?? "")
        self.supplier_user_id = try container.decodeIfPresent(Int.self, forKey: .supplier_user_id)
        self.supplier_user_status = try container.decodeIfPresent(String.self, forKey: .supplier_user_status)
        self.supplier_user_status_reason = try container.decodeIfPresent(String.self, forKey: .supplier_user_status_reason)
        self.company_name = try container.decodeIfPresent(String?.self, forKey: .company_name) ?? ""
        self.faq = try container.decodeIfPresent(String?.self, forKey: .faq) ?? ""
        self.share_link = try container.decodeIfPresent(String?.self, forKey: .share_link) ?? ""
        self.privacy_policy = try container.decodeIfPresent(String?.self, forKey: .privacy_policy) ?? ""
        self.terms_and_condition = try container.decodeIfPresent(String?.self, forKey: .terms_and_condition) ?? ""
        self.booking_address_response = try container.decodeIfPresent(BookingAddress?.self, forKey: .booking_address_response) ?? nil
        self.state = try container.decodeIfPresent(String?.self, forKey: .state) ?? ""
        self.district = try container.decodeIfPresent(String?.self, forKey: .district) ?? ""
        self.address_country = try container.decodeIfPresent(String?.self, forKey: .address_country) ?? ""
        self.is_user_profile_complete = try container.decodeIfPresent(Bool.self, forKey: .is_user_profile_complete)
        self.user_document_status = try container.decodeIfPresent(String.self, forKey: .user_document_status)
        self.supplier_user_document_status = try container.decodeIfPresent(String.self, forKey: .supplier_user_document_status)
    }
    
    init() {
        self.first_name = ""
        self.last_name = ""
        self.about = ""
        self.supplier_status = ""
        self.is_supplier = false
        self.total_items = 0
        self.total_review_as_customer = 0
        self.total_review_as_supplier = 0
        self.portfolio_items = []
        self.review_as_supplier = []
        self.review_as_customer = []
        self.supplier_schedules = []
        self.user_status = ""
        self.status_reason = ""
        self.address = ""
        self.city = ""
        self.apartment_zone = ""
        self.additional_direction = ""
        self.supplier_image = ""
        self.is_customer_profile_completed = false
        self.total_average_reviews = 0.0
//        self.min_price = try container.decodeIfPresent(Double.self, forKey: .min_price)
//        self.max_price = try container.decodeIfPresent(Double.self, forKey: .max_price)
        self.min_price = 0.0
        self.max_price = 0.0
        self.supplier_nationality_flag = ""
        
        self.currency_code = ""
        self.currency_id = 0
        self.currency_symbol = ""
        self.customer_image = ""
        self.customer_nationality_flag = ""
        self.latitude = 0.0
        self.longitude = 0.0
        self.supplier_user_id = 0
        self.supplier_user_status = ""
        self.supplier_user_status_reason = ""
        self.company_name = ""
        self.faq = ""
        self.share_link = ""
        self.privacy_policy = ""
        self.terms_and_condition = ""
        self.booking_address_response = nil
        self.state = ""
        self.district = ""
        self.address_country = ""
        self.is_user_profile_complete = false
        self.user_document_status = ""
        self.supplier_user_document_status = ""
    }
    
}
