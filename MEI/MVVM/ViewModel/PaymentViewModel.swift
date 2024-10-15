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
        LocalizedText.payment_will_be_charged_to_iTunes_account_at_confirmation_of_purchase.localized(),
        LocalizedText.subscription_automatically_renews_unless_auto_renew_is_turned_off_at_least_24_hours_before_the_end_of_the_current_period_.localized(),
        LocalizedText.subscriptions_may_be_managed_by_the_user_and_auto_renewal_may_be_turned_off_by_going_to_the_user_s_account_settings_after_purchase.localized()
//    "Payment will be charged to iTunes Account at confirmation of purchase.",
//    "Subscription automatically renews unless auto-renew is turned off at least 24-hours before the end of the current period.",
//    "Account will be charged for renewal within 24-hours prior to the end of the current period, and identify the cost of the renewal."
    ]
    
    func fetchSubscription() {
        actualSubscriptions = [
            MeiSubscription(id: "1", price: 500.00, name: LocalizedText.monthly_subscription.localized(), currency_code: "US", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true),
            MeiSubscription(id: "2", price: 1500.00, name: LocalizedText.annual_subscription.localized(), currency_code: "US", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true)
        ]
        
        subscriptions = actualSubscriptions
    }
    
}
