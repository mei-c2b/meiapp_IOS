//
//  PaymentViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import Foundation
import StoreKit

class PaymentViewModel: ObservableObject {
//    private var actualSubscriptions: [MeiSubscription] = []
//    @Published var subscriptions: [MeiSubscription] = []
    @Published var isDismiss: Bool = false
    @Published var subscriptionOption: SubscriptionOption?
    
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
    
    
//    func addSubscription(_ transaction: SKPaymentTransaction, receiptDatabase64EncodedString: String, latestReceipt: InAppPurchaseInfo?) {
    func addSubscription(_ transaction: SKPaymentTransaction, receiptDatabase64EncodedString: String) {
        isLoading = true
//        let transactionDate: String = transaction.transactionDate != nil ? transaction.transactionDate!.description : ""
        let productIdentifier: String = transaction.payment.productIdentifier.contains("monthly") ? "monthly" : "annually"
        let transactionIdentifier: String = transaction.original != nil ? transaction.original!.transactionIdentifier ?? "" : ""
        print("transaction.payment.productIdentifier \(transaction.payment.productIdentifier)")
        Task {
            
            let request = CreateSupplierSubscriptionRequest(
                orderId: "",
                productId: productIdentifier,//transaction.payment.productIdentifier,
                purchaseTime: "\(transaction.transactionDate?.timeIntervalSince1970 ?? 0.0)",
                purchaseState: transaction.transactionState.rawValue,
//                purchaseToken: transaction.transactionIdentifier ?? "",
                purchaseToken: transactionIdentifier,
                receiptDatabase64EncodedString: receiptDatabase64EncodedString,
                quantity: transaction.payment.quantity,
                autoRenewing: true,
                acknowledged: false,
                appleID: "",
                deviceType: Constant.deviceType,
                userID: "\(Prefs.shared.isUserID)"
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
    
  
    
    func appleReciptVerify(receiptData: String, compilation: @escaping (_ status: Bool) -> Void) {
        let buyitunesURL = "https://buy.itunes.apple.com/verifyReceipt"
//        let sandboxitunesURL = "https://sandbox.itunes.apple.com/verifyReceipt"
        isLoading = true
        APIServices().appleReceiptVerify(encodedReceipt: receiptData,url: buyitunesURL) { result, status, response in
//            if status == 21007 {
//                APIServices().appleReceiptVerify(encodedReceipt: receiptData,url: sandboxitunesURL) { result, status, response in
                    DispatchQueue.main.async {
                        self.isLoading = false
                        let isReceived = self.purchaseReceiptVerification(status)
                        if isReceived == true {
                            let isPurchased = self.latestReceiptInfoIsPurchased(data: result)
                            compilation(isPurchased)
                        } else {
                            compilation(isReceived)
                        }
                    }
                    print(result)
                } failure: { failureMsg in
                    DispatchQueue.main.async {
                        self.isLoading = false
                        compilation(false)
                    }
                    print(failureMsg)
                }
//            } else {
//                DispatchQueue.main.async {
//                    self.isLoading = false
//                    let isReceived = self.purchaseReceiptVerification(status)
//                    if isReceived == true {
//                        let isPurchased = self.latestReceiptInfoIsPurchased(data: result)
//                        compilation(isPurchased)
//                    } else {
//                        compilation(isReceived)
//                    }
//                }
//                print(result)
//            }
//        } failure: { failureMsg in
//            DispatchQueue.main.async {
//                self.isLoading = false
//                compilation(false)
//            }
//            print(failureMsg)
//        }
    }
    
    func latestReceiptInfoIsPurchased(data: Any) -> Bool {
        let result = data as? NSDictionary
        let latestReceiptInfo = result?["latest_receipt_info"] as? [NSDictionary]
        if let receipt = latestReceiptInfo?.first {
            let expires_date = receipt["expires_date"] //formate Etc/GMT
            let dateFormatter = DateFormatter()
            // Set the date format to match the provided string
//            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
            // Set the time zone to UTC since Etc/GMT uses UTC
//            dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
            // Parse the date string into a Date object
            var expireDate : Date?
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss VV"
            if let expirationDate = dateFormatter.date(from: expires_date as! String) {
                print("Expiration Date: \(expirationDate)")
                expireDate = expirationDate
            }
            
//            // Add 20 days to the current date
//            let calendar = Calendar.current
//            if let newExpiryDate = calendar.date(byAdding: .day, value: 20, to: expireDate!) {
//                // Print the new date
//                print("New date after adding 20 days: \(newExpiryDate)")
//                expireDate = newExpiryDate
//            } else {
//                print("Error adding 20 days to the date.")
//            }


            let currentDateStr = dateFormatter.string(from: Date())
            let currentDate : Date? = dateFormatter.date(from: currentDateStr)
            
            
            
            // Compare the two dates
            if currentDate != nil && expireDate != nil {
                if currentDate! > expireDate! {
                    print("The current date is after the expires purchase date. current date is \(currentDate!) and expirydate \(expireDate!)")
                    return false
                } else if currentDate! < expireDate! {
                    print("The current date is before the expires purchase date.")
                    return true
                } else {
                    print("The current date is the same as the expires purchase date.")
                    return true
                }
            } else {
                return false
            }
//            // Optional: Calculate the time difference in seconds
//            let timeDifference = currentDate.timeIntervalSince(expiresPurchaseDate)
//            print("Time difference in seconds: \(timeDifference)")
            
        } else {
            return false
        }
    }
    
    func purchaseReceiptVerification(_ status: Int) -> Bool {
        switch status {
        case 21000:
            print("The request to the App Store didn’t use the HTTP POST request method.")
            return false
        case 21001:
            print("The App Store no longer sends this status code.")
            return false
        case 21002:
            print("The data in the receipt-data property is malformed or the service experienced a temporary issue. Try again.")
            return false
        case 21003:
            print("The system couldn’t authenticate the receipt.")
            return false
        case 21004:
            print("The shared secret you provided doesn’t match the shared secret on file for your account.")
            return false
        case 21005:
            print("The receipt server was temporarily unable to provide the receipt. Try again.")
            return false
        case 21006:
            print("This receipt is valid, but the subscription is in an expired state. When your server receives this status code, the system also decodes and returns receipt data as part of the response. This status only returns for iOS 6-style transaction receipts for auto-renewable subscriptions.")
            return false
        case 21007:
            print(" This receipt is from the test environment, but you sent it to the production environment for verification.")
            return false
        case 21008:
            print("This receipt is from the production environment, but you sent it to the test environment for verification.")
            return false
        case 21009:
            print("Internal data access error. Try again later.")
            return false
        case 21010:
            print("The system can’t find the user account or the user account has been deleted.")
            return false
        case 21105:
            print("internal data access error")
            return false
        case 0:
            print("receiptData verfied success!")
            return true
        case 1:
            print("receiptData verfied failed!")
            return false
        default:
            print("receiptData something went wrong!")
            return false
        }
    }
    
    //New added Checks
    func appleReciptVerifyResponse(receiptData: String, compilation: @escaping (_ status: Bool,_ response: ReceiptValidationResponse?, _ responseData: Data?) -> Void) {
//        let buyitunesURL = "https://buy.itunes.apple.com/verifyReceipt"
        let sandboxitunesURL = "https://sandbox.itunes.apple.com/verifyReceipt"
        isLoading = true
//        APIServices().appleReceiptVerify(encodedReceipt: receiptData,url: buyitunesURL) { result, status, response  in
//            if status == 21007 {
                APIServices().appleReceiptVerify(encodedReceipt: receiptData,url: sandboxitunesURL) { result, status, response in
                    DispatchQueue.main.async {
                        self.isLoading = false
                        let isReceived = self.purchaseReceiptVerification(status)
                        if isReceived == true {
                            let purchaseResult = self.receiptValidationResponse(jsonData: response)
                            compilation(purchaseResult.0, purchaseResult.1, response)
                        } else {
                            compilation(isReceived, nil, response)
                        }
                    }
                    print(result)
                } failure: { failureMsg in
                    DispatchQueue.main.async {
                        self.isLoading = false
                        compilation(false, nil, nil)
                    }
                    print(failureMsg)
                }
//            } else {
//                DispatchQueue.main.async {
//                    self.isLoading = false
//                    let isReceived = self.purchaseReceiptVerification(status)
//                    if isReceived == true {
//                        let purchaseResult = self.receiptValidationResponse(jsonData: response)
//                        compilation(purchaseResult.0, purchaseResult.1, response)
//                    } else {
//                        compilation(isReceived, nil, nil)
//                    }
//                }
//                print(result)
//            }
//        } 
//    failure: { failureMsg in
//            DispatchQueue.main.async {
//                self.isLoading = false
//                compilation(false, nil, nil)
//            }
//            print(failureMsg)
//        }
    }
    
    private func receiptValidationResponse(jsonData: Data?) -> (Bool, ReceiptValidationResponse?){
        
        guard let jsonData = jsonData else {
            return (false, nil)
        }
        
        let decoder = JSONDecoder()
        do {
            let receiptResponse = try decoder.decode(ReceiptValidationResponse.self, from: jsonData)
            // Process the response, for example, check if the subscription is auto-renewing
            if receiptResponse.latest_receipt_info.first != nil {
                return (true, receiptResponse)
            } else {
                return (false, receiptResponse)
            }
        } catch {
            print("Failed to parse receipt data.")
            print("Error decoding JSON: \(error)")
            return (false, nil)
        }
        
    }
    
    
    // new added api
    func verifyTransactionID(transactionIdentifier: String, compilation: @escaping (_ status: Bool) -> Void) {
        APIServices.shared.verifySubscriptionTransactionID(transactionIdentifier: transactionIdentifier) { result in
            DispatchQueue.main.async {
                self.isLoading = false
                if result?.data.is_supplier_transaction == true {
                    compilation(true)
                } else {
                    compilation(false)
                }
            }
            print(result as Any)
        } failure: { failureMsg in
            DispatchQueue.main.async {
                self.isLoading = false
                compilation(false)
            }
            print(failureMsg)
        }

    }
    
}

extension PaymentViewModel {
    
    func getSubscriptionOption(compilation: @escaping (_ status: Bool) -> Void) {
        APIServices.shared.subscriptionOption() { result in
            DispatchQueue.main.async {
                self.isLoading = false
                self.subscriptionOption = result?.data
                self.alertMessage = result?.message ?? ""
                if self.subscriptionOption == nil {
                    self.isShowAlert = true
                }
                compilation(true)
            }
            print(" check Success ff \(result as Any)")
            print(result as Any)
        } failure: { failureMsg in
            DispatchQueue.main.async {
                self.alertMessage = failureMsg
                self.isLoading = false
                self.isShowAlert = true
                compilation(false)
            }
            print(" check failure\(failureMsg)")
        }
    }
    
}
