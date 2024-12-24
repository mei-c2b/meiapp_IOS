//
//  PaymentViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import Foundation
import StoreKit

class PaymentViewModel: ObservableObject {
    private var actualSubscriptions: [MeiSubscription] = []
    @Published var subscriptions: [MeiSubscription] = []
    @Published var isDismiss: Bool = false
    var paymentInfo = [
        LocalizedText.payment_will_be_charged_to_iTunes_account_at_confirmation_of_purchase.localized(),
        LocalizedText.subscription_automatically_renews_unless_auto_renew_is_turned_off_at_least_24_hours_before_the_end_of_the_current_period_.localized(),
        LocalizedText.subscriptions_may_be_managed_by_the_user_and_auto_renewal_may_be_turned_off_by_going_to_the_user_s_account_settings_after_purchase.localized()
//    "Payment will be charged to iTunes Account at confirmation of purchase.",
//    "Subscription automatically renews unless auto-renew is turned off at least 24-hours before the end of the current period.",
//    "Account will be charged for renewal within 24-hours prior to the end of the current period, and identify the cost of the renewal."
    ]
    
//    func fetchSubscription() {
//        actualSubscriptions = [
//            MeiSubscription(id: "1", price: 500.00, name: LocalizedText.monthly_subscription.localized(), currency_code: "US", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true),
//            MeiSubscription(id: "2", price: 1500.00, name: LocalizedText.annual_subscription.localized(), currency_code: "US", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true)
//        ]
//        
//        subscriptions = actualSubscriptions
//    }
    
    @Published var isLoading: Bool = false
    @Published var alertMessage: String = ""
    @Published var isShowAlert: Bool = false
    
//    func addSubscription(_ transaction: SKPaymentTransaction) {
//        isLoading = true
//        let productIdentifier: String = transaction.payment.productIdentifier.contains("monthly") ? "monthly" : "annually"
//        let request = CreateSupplierSubscriptionRequest(
//            orderId: "",
//            productId: productIdentifier,//transaction.payment.productIdentifier,
//            purchaseTime: "\(transaction.transactionDate?.timeIntervalSinceNow ?? 0.0)",
//            purchaseState: transaction.transactionState.rawValue,
//            purchaseToken: transaction.transactionIdentifier ?? "",
//            quantity: transaction.payment.quantity,
//            autoRenewing: false,
//            acknowledged: false
//        )
//        print("request: \(request)")
//        print("call subscription api")
//        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
//            self.isLoading = false
//        }
//       
//    }
    
    
    func addSubscription(_ transaction: SKPaymentTransaction) {
        isLoading = true
//        let transactionDate: String = transaction.transactionDate != nil ? transaction.transactionDate!.description : ""
        let productIdentifier: String = transaction.payment.productIdentifier.contains("monthly") ? "monthly" : "annually"
        Task {
            let request = CreateSupplierSubscriptionRequest(
                orderId: "",
                productId: productIdentifier,//transaction.payment.productIdentifier,
                purchaseTime: "\(transaction.transactionDate?.timeIntervalSince1970 ?? 0.0)",
                purchaseState: transaction.transactionState.rawValue,
                purchaseToken: transaction.transactionIdentifier ?? "",
                quantity: transaction.payment.quantity,
                autoRenewing: false,
                acknowledged: false
            )
//            securePurchaseDetail(transaction, request, meiServerStatus: nil)
            
            APIServices.shared.callSupplierSubscriptionApi(request: request) { result in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.isDismiss = result?.status ?? false
                    self.alertMessage = result?.message ?? ""
                    self.isShowAlert = true
//                    self.securePurchaseDetail(transaction, request, meiServerStatus: result?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.isDismiss = false
                    self.alertMessage = failureMsg
                    self.isShowAlert = true
//                    self.securePurchaseDetail(transaction, request, meiServerStatus: false)
                }
            }
        }
    }
    
//    private func securePurchaseDetail(_ transaction: SKPaymentTransaction,_ request: CreateSupplierSubscriptionRequest, meiServerStatus: Bool?) {
//        let purchaseSubcriptionPayment = MeiPurchaseSubcriptionPayment(
//            orderId: request.orderId,
//            productId: request.productId,
//            purchaseTime: Int(request.purchaseTime),
//            purchaseState: request.purchaseState,
//            purchaseToken: request.purchaseToken,
//            quantity: request.quantity,
//            autoRenewing: request.autoRenewing,
//            acknowledged: request.acknowledged,
//            userID: Prefs.shared.isUserID,
//            userEmail: Prefs.shared.isEmail,
//            userDeviceRegion: NSLocale.current.region?.identifier,
//            meiServerStatus: meiServerStatus,
//            sktransactionDate: transaction.transactionDate,
//            sktransactionIdentifier: transaction.transactionIdentifier,
//            sktransactionStateRawValue: transaction.transactionState.rawValue,
//            sktransactionPaymentQuantity: transaction.payment.quantity,
//            sktransactionPaymentProductIdentifier: transaction.transactionIdentifier
//        )
//        Prefs.shared.purchaseSubcriptionPayment = purchaseSubcriptionPayment
//    }
    
//    private func updateSecurePurchaseDetail() {
//        var detail = Prefs.shared.purchaseSubcriptionPayment
//        MeiPurchaseSubcriptionPayment(
//            orderId: detail.orderId,
//            productId: detail.productId,
//            purchaseTime: detail.purchaseTime,
//            purchaseState: detail.purchaseState,
//            purchaseToken: detail.purchaseToken,
//            quantity: detail.quantity,
//            autoRenewing: detail.autoRenewing,
//            acknowledged: detail.acknowledged,
//            userID: detail.userID,
//            userEmail: detail.userEmail,
//            userDeviceRegion: detail.userDeviceRegion,
//            meiServerStatus: false,
//            sktransactionDate: detail.sktransactionDate,
//            sktransactionIdentifier: detail.sktransactionIdentifier,
//            sktransactionStateRawValue: detail.sktransactionStateRawValue,
//            sktransactionPaymentQuantity: detail.sktransactionPaymentQuantity,
//            sktransactionPaymentProductIdentifier: detail.sktransactionPaymentProductIdentifier
//        )
//        Prefs.shared.purchaseSubcriptionPayment = detail
//    }
    
//    private func removeSecurePurchaseDetail() {
//        Prefs.shared.purchaseSubcriptionPayment = MeiPurchaseSubcriptionPayment(orderId: nil, productId: nil, purchaseTime: nil, purchaseState: nil, purchaseToken: nil, quantity: nil, autoRenewing: nil, acknowledged: nil, userID: nil, userEmail: nil, userDeviceRegion: nil, meiServerStatus: nil, sktransactionDate: nil, sktransactionIdentifier: nil, sktransactionStateRawValue: nil, sktransactionPaymentQuantity: nil, sktransactionPaymentProductIdentifier: nil)
//    }
    
    
//    func validationRestoreSubscription() {
//        let meiPurchaseSubcriptionPayment = Prefs.shared.purchaseSubcriptionPayment
//        if Prefs.shared.isEmail == meiPurchaseSubcriptionPayment.userEmail && Prefs.shared.purchaseSubcriptionPayment.sktransactionIdentifier == meiPurchaseSubcriptionPayment.sktransactionIdentifier {
//            print("validationRestoreSubscription success")
//            restoreSubscription()
//        } else {
//            print("validationRestoreSubscription failed")
//        }
//        
//    }
    
//    private func restoreSubscription() {
//        print("mei restoreSubscription start")
//        let transaction = Prefs.shared.purchaseSubcriptionPayment
//        let productIdentifier: String = (transaction.sktransactionPaymentProductIdentifier ?? "").contains("monthly") ? "monthly" : "annually"
//        Task {
//          
//            let request = CreateSupplierSubscriptionRequest(
//                orderId: transaction.orderId ?? "",
//                productId: productIdentifier,
//                purchaseTime: "\(transaction.sktransactionDate?.timeIntervalSince1970 ?? 0.0)",
//                purchaseState: transaction.sktransactionStateRawValue ?? 0,
//                purchaseToken: transaction.sktransactionIdentifier ?? "",
//                quantity: transaction.sktransactionPaymentQuantity ?? 0,
//                autoRenewing: transaction.autoRenewing ?? false,
//                acknowledged: transaction.acknowledged ?? false
//            )
//            APIServices.shared.callSupplierSubscriptionApi(request: request) { result in
//                DispatchQueue.main.async {
//                    if result?.statusCode == 200 {
//                        print("mei restoreSubscription end with success")
//                        self.removeSecurePurchaseDetail()
//                    } else {
//                        print("mei restoreSubscription end with failed")
//                        self.updateSecurePurchaseDetail()
//                    }
//                 
//                }
//            } failure: { failureMsg in
//                DispatchQueue.main.async {
//                    self.updateSecurePurchaseDetail()
//                    print("mei restoreSubscription end with failed")
//                }
//            }
//        }
//    }
    
}
