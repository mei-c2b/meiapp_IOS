//
//  OrdersModel.swift
//  MEI
//
//  Created by Visions  IOS on 16/10/24.
//

import Foundation

struct OrderModel: Codable {
    let id: Int
    let order_number: String
    let booking_date_time: String
    let customer_name: String
    let total_price: Double
    let order_date_time: String
    let supplier_name: String
    let status: String
}

struct BookingDataModel: Codable {
    let booking_id: Int
    let order_number: String
}
