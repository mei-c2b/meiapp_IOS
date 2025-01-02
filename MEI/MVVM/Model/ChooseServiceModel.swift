//
//  ChooseServiceModel.swift
//  MEI
//
//  Created by Visions  IOS on 15/10/24.
//

import Foundation

struct ChooseServiceModel: Codable {
    var supplierID: Int
    var bookingDateTime: String
    var isDelivery: Bool
    var bookingAddress, bookingAddressAdditionalDirection: String?
    var additionalFee, discount, totalPrice: Double
    var additionalFeeReason, bookingAdditionalInformation, paymentMode: String
    var city, apartmentZone: String?
    var latitude, longitude: Double
    var bookingItems: [BookingItem]?
    var name: String
    var founded: Int?
    var members: [String]?
    var district: String?
    var state: String?
    var address_country: String?

    enum CodingKeys: String, CodingKey {
        case supplierID = "supplier_id"
        case bookingDateTime = "booking_date_time"
        case isDelivery = "is_delivery"
        case bookingAddress = "booking_address"
        case bookingAddressAdditionalDirection = "booking_address_additional_direction"
        case additionalFee = "additional_fee"
        case discount
        case totalPrice = "total_price"
        case additionalFeeReason = "additional_fee_reason"
        case bookingAdditionalInformation = "booking_additional_information"
        case paymentMode = "payment_mode"
        case latitude, longitude, city
        case apartmentZone = "apartment_zone"
        case bookingItems = "booking_items"
        case name, founded, members
    }
    
    init() {
        self.supplierID = 0
        self.bookingDateTime = ""
        self.isDelivery = false
        self.bookingAddress = nil
        self.bookingAddressAdditionalDirection = nil
        self.additionalFee = 0
        self.discount = 0
        self.totalPrice = 0
        self.additionalFeeReason = ""
        self.bookingAdditionalInformation = ""
        self.paymentMode = ""
        self.latitude = 0
        self.longitude = 0
        self.city = nil
        self.apartmentZone = nil
        self.bookingItems = nil
        self.name = ""
        self.founded = nil
        self.members = nil
        self.district = ""
        self.state = ""
        self.address_country = ""
    }
}

// MARK: - BookingItem
struct BookingItem: Codable {
    let supplierItemID: Int
    let itemPrice: Double
    let itemUnit: String
    let quantity, hours, minutes: Int

    enum CodingKeys: String, CodingKey {
        case supplierItemID = "supplier_item_id"
        case itemPrice = "item_price"
        case itemUnit = "item_unit"
        case quantity, hours, minutes
    }
}

