//
//  PaymentViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import Foundation

class PaymentViewModel: ObservableObject {
    @Published var actualSubscriptions: [MeiSubscription] = []
    @Published var subscriptions: [MeiSubscription] = []
    var paymentInfo = [
    "Payment will be charged to iTunes Account at confirmation of purchase.",
    "Subscription automatically renews unless auto-renew is turned off at least 24-hours before the end of the current period.",
    "Account will be charged for renewal within 24-hours prior to the end of the current period, and identify the cost of the renewal."
    ]
    
    func fetchSubscription() {
        actualSubscriptions = [
            MeiSubscription(id: "1", price: 500.00, name: "Monthly Subscription", currency_code: "US", currency_symbol: "$", creation_date: "23 july 2023", isActive: true),
            MeiSubscription(id: "1", price: 1500.00, name: "Annual Subscription", currency_code: "US", currency_symbol: "$", creation_date: "23 july 2023", isActive: true)
        ]
        
        subscriptions = actualSubscriptions
    }
}
