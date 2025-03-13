//
//  OrdersModel.swift
//  MEI
//
//  Created by Visions  IOS on 16/10/24.
//

import Foundation

//"booking_date_time" = "2024-10-29T17:16:00";
//"currency_code" = INR;
//"currency_symbol" = "\U20b9";
//"customer_name" = "janaina almeida";
//id = 9;
//"order_date_time" = "2024-10-29T14:18:40";
//"order_number" = "#001-009";
//"profile_img" = "static/users/profile_25a4b3eb-6e6d-4b6b-a1b0-f2893bfd9597.jpg";
//status = accepted;
//"supplier_name" = "Abhishek Soni";
//"total_price" = "391.49";

struct OrderModel: Codable {
    let id: Int
    let order_number: String
    let booking_date_time: String
    let customer_name: String
    let total_price: Double
    let order_date_time: String
    let supplier_name: String
    let status: String
    
    let currency_code: String
    let currency_symbol: String
    let profile_img: String
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.order_number = try container.decode(String.self, forKey: .order_number)
        self.booking_date_time = try container.decode(String?.self, forKey: .booking_date_time) ?? "" //null issue fixed with optional value
        self.customer_name = try container.decode(String.self, forKey: .customer_name)
        self.total_price = try Double(container.decode(String.self, forKey: .total_price) ?? "") ?? 0.0
        self.order_date_time = try container.decode(String.self, forKey: .order_date_time)
        self.supplier_name = try container.decode(String.self, forKey: .supplier_name)
        self.status = try container.decode(String.self, forKey: .status)
        
        self.currency_code = try container.decode(String.self, forKey: .currency_code)
        self.currency_symbol = try container.decode(String.self, forKey: .currency_symbol)
        self.profile_img = try container.decode(String?.self, forKey: .profile_img) ?? "" //null issue fixed with optional value
    }
    
}

struct BookingDataModel: Codable {
    let booking_id: Int
    let order_number: String
}

struct OrderDetails: Codable {
    let id: Int
    let booking_date_time: String
    let customer_name: String
    let order_date_time: String
    let order_number: String
    let status: String
    let supplier_name: String
    let total_price: Double
    
    let additional_fee: Double
    let additional_fee_reason: String
    let apartment_zone: String
    let bank_details_verified: String
    let booking_additional_information: String
    let booking_address: String
    let booking_address_additional_direction: String
    let cancelled_by: String?
    let cancelled_reason: String?
    let city: String
    let customer_email: String
    let discount: Double
    let is_delivery: Bool
    let is_review_posted: Bool
    let latitude: String
    let longitude: String
    let payment_mode: String
    let rating: Double
    let supplier_email: String
    let supplier_id: Int
    let user_id: Int
    let booking_items: [OrderItem]
    let currency_code: String
    let currency_symbol: String
    let discounted_price: Double
    let is_bank_detail_added: Bool
    let payment_intent: String
    let supplier_user_id: Int
    let is_cancel_active: Bool
    let is_customer_review_posted: Bool
    let transaction_date: String
    
    init() {
        self.id = -1
        self.booking_date_time = ""
        self.customer_name = ""
        self.order_date_time = ""
        self.order_number = ""
        self.status = ""
        self.supplier_name = ""
        self.total_price = 0.0
        self.additional_fee = 0.0
        self.additional_fee_reason = ""
        self.apartment_zone = ""
        self.bank_details_verified = ""
        self.booking_additional_information = ""
        self.booking_address = ""
        self.booking_address_additional_direction = ""
        self.cancelled_by = ""
        self.cancelled_reason = ""
        self.city = ""
        self.customer_email = ""
        self.discount = 0.0
        self.is_delivery = false
        self.is_review_posted = false
        self.latitude = ""
        self.longitude = ""
        self.payment_mode = ""
        self.rating = 0.0
        self.supplier_email = ""
        self.supplier_id = -1
        self.user_id = -1
        self.booking_items = []
        self.currency_code = ""
        self.currency_symbol = ""
        self.discounted_price = 0.0
        self.is_bank_detail_added = false
        self.payment_intent = ""
        self.supplier_user_id = -1
        self.is_cancel_active = false
        self.is_customer_review_posted = false
        self.transaction_date = ""
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.booking_date_time = try container.decode(String?.self, forKey: .booking_date_time) ?? "" //null issue fixed with optional value
        self.customer_name = try container.decode(String.self, forKey: .customer_name)
        self.order_date_time = try container.decode(String.self, forKey: .order_date_time)
        self.order_number = try container.decode(String.self, forKey: .order_number)
        self.status = try container.decode(String.self, forKey: .status)
        self.supplier_name = try container.decode(String.self, forKey: .supplier_name)
        self.total_price = try Double(container.decode(String.self, forKey: .total_price)) ?? 0.0 //wrong value formate type issue fixed with value conversion
        self.additional_fee = try Double(container.decode(String.self, forKey: .additional_fee)) ?? 0.0 //wrong value formate type issue fixed with value conversion
        self.additional_fee_reason = try container.decode(String.self, forKey: .additional_fee_reason)
        self.apartment_zone = try container.decode(String.self, forKey: .apartment_zone)
        self.bank_details_verified = try container.decode(String.self, forKey: .bank_details_verified)
        self.booking_additional_information = try container.decode(String.self, forKey: .booking_additional_information)
        self.booking_address = try container.decode(String.self, forKey: .booking_address)
        self.booking_address_additional_direction = try container.decode(String.self, forKey: .booking_address_additional_direction)
        self.cancelled_by = try container.decode(String?.self, forKey: .cancelled_by) ?? "" //null issue fixed with optional value
        self.cancelled_reason = try container.decode(String?.self, forKey: .cancelled_reason) ?? "" //null issue fixed with optional value
        self.city = try container.decode(String.self, forKey: .city)
        self.customer_email = try container.decode(String.self, forKey: .customer_email)
        self.discount = try Double(container.decode(String.self, forKey: .discount)) ?? 0.0 //wrong value formate type issue fixed with value conversion
        self.is_delivery = try container.decode(Bool.self, forKey: .is_delivery)
        self.is_review_posted = try container.decode(Bool.self, forKey: .is_review_posted)
        self.latitude = try container.decode(String.self, forKey: .latitude)
        self.longitude = try container.decode(String.self, forKey: .longitude)
        self.payment_mode = try container.decode(String.self, forKey: .payment_mode)
        self.rating = try container.decode(Double?.self, forKey: .rating) ?? 0.0 //null issue fixed with optional value
        self.supplier_email = try container.decode(String.self, forKey: .supplier_email)
        self.supplier_id = try container.decode(Int.self, forKey: .supplier_id)
        self.user_id = try container.decode(Int.self, forKey: .user_id)
        self.booking_items = try container.decode([OrderItem].self, forKey: .booking_items)
        self.currency_code = try container.decode(String.self, forKey: .currency_code)
        self.currency_symbol = try container.decode(String.self, forKey: .currency_symbol)
        self.discounted_price = try Double(container.decode(String.self, forKey: .discounted_price)) ?? 0.0 //wrong value formate type issue fixed with value conversion
        self.is_bank_detail_added = try container.decode(Bool.self, forKey: .is_bank_detail_added)
        self.payment_intent = try container.decode(String.self, forKey: .payment_intent)
        self.supplier_user_id = try container.decode(Int.self, forKey: .supplier_user_id)
        self.is_cancel_active = try container.decode(Bool.self, forKey: .is_cancel_active)
        self.is_customer_review_posted = try container.decode(Bool.self, forKey: .is_customer_review_posted)
        self.transaction_date = try container.decode(String?.self, forKey: .transaction_date) ?? ""
    }

}

struct OrderItem: Codable {
    let id: Int
    let supplier_item_id: Int?
    let item_name: String
    let item_image: String
    let item_price: Double
    let item_unit: String
    let quantity: Int
    let hours: Int
    let minutes: Int
    let currency_code: String
    let currency_symbol: String
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.supplier_item_id = try container.decode(Int?.self, forKey: .supplier_item_id)
        self.item_name = try container.decode(String.self, forKey: .item_name)
        self.item_price = try Double(container.decode(String.self, forKey: .item_price)) ?? 0.0 //wrong value formate type issue fixed with value conversion
        self.item_unit = try container.decode(String.self, forKey: .item_unit)
        self.quantity = try container.decode(Int.self, forKey: .quantity)
        self.hours = try container.decode(Int.self, forKey: .hours)
        self.minutes = try container.decode(Int.self, forKey: .minutes)
        self.currency_code = try container.decode(String.self, forKey: .currency_code)
        self.currency_symbol = try container.decode(String.self, forKey: .currency_symbol)
        self.item_image = try container.decode(String?.self, forKey: .item_image) ?? ""
    }
}
