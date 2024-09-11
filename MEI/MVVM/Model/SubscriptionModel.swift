//
//  SubscriptionModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import SwiftUI

struct MeiSubscription: Codable, Identifiable {
    let id: String
    let price: Double
    let name: String
    let currency_code: String
    let currency_symbol: String
    let creation_date: String
    let isActive: Bool
    
//    init(id: String, price: Double, name: String, currency_code: String, currency_symbol: String, creation_date: String, isActive: Bool) {
//        self.id = id
//        self.price = price
//        self.name = name
//        self.currency_code = currency_code
//        self.currency_symbol = currency_symbol
//        self.creation_date = creation_date
//        self.isActive = isActive
//    }
}

