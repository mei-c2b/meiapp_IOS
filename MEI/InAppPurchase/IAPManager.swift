import Foundation
import StoreKit

class IAPManager: NSObject, ObservableObject {
    @Published var products: [SKProduct] = []
    @Published var purchaseInProgress: Bool = false
    @Published var restorePurchaseInProgress: Bool = false
    @Published var restorePurchaseTransaction: SKPaymentTransaction?

    private var productRequest: SKProductsRequest?
    
    @Published var purchasedProductIdentifiers = Set<String>()
    @Published var transaction : SKPaymentTransaction?
    @Published var isTransactionSuccess : Bool = false
    @Published var failedWithError : String = ""
    // Assume you have a user ID to associate with the purchase
    private let userID = Prefs.shared.isUserID
    
    @Published var getProductEnded : Bool = false
    
    override init() {
        super.init()
        SKPaymentQueue.default().add(self) // Add transaction observer
//        fetchProducts()
//        refreshReceipt()
    }
    
    deinit { // Remove observer
            SKPaymentQueue.default().remove(self)
    }
    
    // Fetch products from the App Store
    func fetchProducts(_ productIdentifiers: Set<String>) {
        self.getProductEnded = false
//        let productIdentifiers = Set(["com.meiapp.c2b.monthly","annually_10_percent_discount"])
        print("product Identifier \(productIdentifiers)")
        productRequest = SKProductsRequest(productIdentifiers: productIdentifiers)
        productRequest?.start()
        productRequest?.delegate = self
        refreshReceipt()
    }
    
    
    func refreshReceipt() {
        let request = SKReceiptRefreshRequest()
        request.delegate = self
        request.start()
    }

//    // Fetch products from the App Store
//    func fetchProducts() {
//        let productIdentifiers = Set(["com.meiapp.c2b.monthly","annually_10_percent_discount"])
//        productRequest = SKProductsRequest(productIdentifiers: productIdentifiers)
//        productRequest?.start()
//        productRequest?.delegate = self
//    }

    // Purchase a product
    func purchaseProduct(_ product: SKProduct) {
        guard !purchaseInProgress else { return }
        purchaseInProgress = true

//        let payment = SKPayment(product: product)
        let payment = SKMutablePayment(product: product)
        
        // Set the application username
        payment.applicationUsername = "\(userID)"
        SKPaymentQueue.default().add(payment)
    }

    // Restore purchases
    func restorePurchases() {
        SKPaymentQueue.default().restoreCompletedTransactions()
    }
    
}

// Extend IAPManager to conform to SKProductsRequestDelegate and SKPaymentTransactionObserver
extension IAPManager: SKProductsRequestDelegate, SKPaymentTransactionObserver, SKPaymentQueueDelegate {
    
    // Handle product fetching response
    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        DispatchQueue.main.async {
            //  David
//            self.products = response.products.sorted(by: { $0.productIdentifier == "com.meiapp.c2b.monthly" && $1.productIdentifier != "com.meiapp.c2b.monthly" })
            
            // MOHIT
            self.products = response.products.sorted(by: { $0.productIdentifier == "com.meiapp.c2b.monthly" && $1.productIdentifier != "com.meiapp.c2b.monthly" })
            
//            self.products = response.products
//            
//            let product = response.products.map({ $0.productIdentifier.contains("monthly") }).
//            
//            
//            
//            transaction.payment.productIdentifier.contains("monthly") ? "monthly" : "annually"
            
            self.getProductEnded = true
//                                                                                                                              
            print("product response is \(response.products)")
        }
    }

    // Handle payment transaction updates
    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
        for transaction in transactions {
            switch transaction.transactionState {
            case .purchasing:
                // Handle purchasing
                print("Purchase in progress...")
                break;
            case .purchased:
                // Handle successful purchase
                failedWithError = ""
                handlePurchasedTransaction(transaction)
                isTransactionSuccess = true
                purchaseInProgress = false
                SKPaymentQueue.default().finishTransaction(transaction)
            case .failed:
                // Handle failed transaction
                failedWithError = ""
                if let error = transaction.error {
                    print("Error: \(error.localizedDescription)")
                    isTransactionSuccess = false
                    purchaseInProgress = false
//                    detectError(error: error as NSError)
                    handleFailedTransaction(transaction)
                }
                isTransactionSuccess = false
                purchaseInProgress = false
                SKPaymentQueue.default().finishTransaction(transaction)
            case .restored:
                // Handle restored purchase
                failedWithError = ""
                isTransactionSuccess = false
                purchaseInProgress = false
                SKPaymentQueue.default().finishTransaction(transaction)
                
//            case .deferred:
//                failedWithError = ""
//                isTransactionSuccess = false
//                purchaseInProgress = false
//                SKPaymentQueue.default().finishTransaction(transaction)
            default:
                break
            }
        }
    }

    // Handle restore completed transactions
    func paymentQueueRestoreCompletedTransactionsFinished(_ queue: SKPaymentQueue) {
        // Restore purchases if needed
        print("paymentQueueRestoreCompletedTransactionsFinished")
        
      let transactionResults =  queue.transactions
    
        if transactionResults.count > 1 && transactionResults.first?.original?.transactionDate != nil && transactionResults.last?.original?.transactionDate != nil {
            let firstTransaction = transactionResults.first!
            let lastTransaction = transactionResults.last!
            if firstTransaction.original!.transactionDate! > lastTransaction.original!.transactionDate! {
                restorePurchaseTransaction = firstTransaction
                restorePurchaseInProgress = false
            } else {
                restorePurchaseTransaction = lastTransaction
                restorePurchaseInProgress = false
            }
        } else {
            restorePurchaseTransaction = transactionResults.first
            restorePurchaseInProgress = false
        }
        
    }

    // Handle restore errors
    func paymentQueue(_ queue: SKPaymentQueue, restoreCompletedTransactionsFailedWithError error: Error) {
        print("Restore failed: \(error.localizedDescription)")
    }

    // Implement shouldAddStorePayment for handling custom store payments (e.g., Apple Pay)
    func paymentQueue(_ queue: SKPaymentQueue, shouldAddStorePayment payment: SKPayment, for product: SKProduct) -> Bool {
        // Return true if you want to allow the store payment, false if you want to reject it
        // For example, if you are using Apple Pay or another external payment method.
        // You can add custom logic here to check the payment method or product
        print("shouldAddStorePayment: func paymentQueue ")
        return true
    }
    
}

extension IAPManager {
    // Handle successful purchase
      private func handlePurchasedTransaction(_ transaction: SKPaymentTransaction) {
          DispatchQueue.main.async {
              self.failedWithError = ""
              self.purchasedProductIdentifiers.insert(transaction.payment.productIdentifier)
              self.transaction = transaction
              SKPaymentQueue.default().finishTransaction(transaction)
          }
      }
    
//    private func detectError(error: NSError) {
////        if let error = transaction.error as NSError? {
//            if error.domain == "ASDErrorDomain" && error.code == 907 {
//                // Handle the case where the user cancels authentication
//            } else if error.domain == "AMSErrorDomain" {
//                switch error.code {
//                case 6:
//                    // Handle user cancellation during authentication
//                    print("Authentication failed: User cancelled")
//                    failedWithError = "Authentication failed: User cancelled"
//                    // You may want to prompt the user to try again or handle the flow accordingly.
//                case 100:
//                    // Handle general authentication failure
//                    print("Authentication failed: Invalid credentials or other issue")
//                    failedWithError = "Authentication failed: Invalid credentials or other issue"
//                    // Ask the user to check their Apple ID or sign in again.
//                case 7:
//                    // Handle network-related authentication failure
//                    print("Authentication failed due to network error")
//                    failedWithError = "Authentication failed due to network error"
//                    // Suggest the user check their network connection.
//                case 102:
//                    // Handle the case where no Apple ID is configured
//                    print("No Apple ID configured on the device.")
//                    failedWithError = "No Apple ID configured on the device."
//                    // Prompt the user to configure their Apple ID in Settings.
//                default:
//                    // Handle any other errors or log them for debugging
//                    print("Unknown AMSErrorDomain error code: \(error.code)")
//                    failedWithError = "Unknown AMSErrorDomain error code: \(error.code)"
//                }
//            }
////        }
//    }
    
      // Handle failed purchase
    private func handleFailedTransaction(_ transaction: SKPaymentTransaction) {
        if let error = transaction.error as? SKError {
            switch error.code {
            case .paymentCancelled:
                // User canceled the payment
                failedWithError = LocalizedText.purchase_canceled_by_the_user.localized()//"Purchase canceled by the user."
                print("Purchase canceled by the user.")
           case .paymentInvalid:
//                failedWithError = "The payment was invalid. : \(error.localizedDescription)"
                failedWithError = "\(LocalizedText.the_payment_was_invalid.localized())"
               print("The payment was invalid. : \(error.localizedDescription)")
           case .paymentNotAllowed:
//                failedWithError = "Payments are not allowed on this device. : \(error.localizedDescription)"
                failedWithError = "\(LocalizedText.payments_are_not_allowed_on_this_device.localized())"
               print("Payments are not allowed on this device. : \(error.localizedDescription)")
           case .storeProductNotAvailable:
//                failedWithError = "The product is no longer available. : \(error.localizedDescription)"
                failedWithError = "\(LocalizedText.the_product_is_no_longer_available.localized())"
               print("The product is no longer available. : \(error.localizedDescription)")
           case .cloudServicePermissionDenied:
//                failedWithError = "User does not have permission to access the store. : \(error.localizedDescription)"
                failedWithError = "\(LocalizedText.user_does_not_have_permission_to_access_the_store.localized())"
               print("User does not have permission to access the store. : \(error.localizedDescription)")
           default:
                // Other errors
//                failedWithError = "Transaction failed with error: \(error.localizedDescription)"
                failedWithError = "\(error.localizedDescription)"
               print("Transaction failed with error: \(error.localizedDescription)")
           }
        }
        
        DispatchQueue.main.async {
            SKPaymentQueue.default().finishTransaction(transaction)
        }
    }
      
      // Handle restored purchase
      private func handleRestoredTransaction(_ transaction: SKPaymentTransaction) {
          DispatchQueue.main.async {
              self.purchasedProductIdentifiers.insert(transaction.payment.productIdentifier)
              SKPaymentQueue.default().finishTransaction(transaction)
          }
      }
      
//      // Restore purchases for the user
//      func restorePurchases() {
//          SKPaymentQueue.default().restoreCompletedTransactions()
//      }
     
    // Function to retrieve the receipt data
       func getReceiptData() -> String? {
           guard let receiptURL = Bundle.main.appStoreReceiptURL else {
               print("Receipt URL is nil, no receipt found.")
               return nil
           }
           
           do {
               let receiptData = try Data(contentsOf: receiptURL)
               return receiptData.base64EncodedString(options: [])
           } catch {
               print("Failed to load receipt data: \(error.localizedDescription)")
               return nil
           }
       }
}

// Delegate method to handle the receipt refresh response
extension IAPManager {
    func paymentQueueShouldShowPriceConsent(_ paymentQueue: SKPaymentQueue) -> Bool {
        print("paymentQueueShouldShowPriceConsent")
        return true
    }
    
    func requestDidFinish(_ request: SKRequest) {
        print("Receipt refreshed successfully")
    }
    
    func request(_ request: SKRequest, didFailWithError error: Error) {
        print("Failed to refresh receipt: \(error.localizedDescription)")
    }
}

extension SKProduct {
    var localizedPrice: String? {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = self.priceLocale
        return formatter.string(from: self.price)
    }
}

// check the subscription
import Foundation
import UIKit
import StoreKit
extension UIView {
func openStoreKitManageSubscriptionPreferences() async {
        guard let windowScene = self.window?.windowScene else {
//debugPrint("openStoreKitManagePreferences \(DebuggingIdentifiers.actionOrEventFailed) Failed to open StoreKit Manage Subscription Preferences as windowscene does not exist.")
return
}
do {
try await StoreKit.AppStore.showManageSubscriptions(in: windowScene)
//debugPrint("openStoreKitManagePreferences \(DebuggingIdentifiers.actionOrEventSucceded) Opened StoreKit Manage Subscription Preferences.")
} catch {
//debugPrint("openStoreKitManagePreferences \(DebuggingIdentifiers.actionOrEventFailed) Failed to open StoreKit Manage Subscription Preferences with error \(error).")
}
}
}
