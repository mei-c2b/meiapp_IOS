import Foundation
import StoreKit

class IAPManager: NSObject, ObservableObject {
    @Published var products: [SKProduct] = []
    @Published var purchaseInProgress: Bool = false

    private var productRequest: SKProductsRequest?
    
    @Published var purchasedProductIdentifiers = Set<String>()
    @Published var transaction : SKPaymentTransaction?
    @Published var isTransactionSuccess : Bool = false
    
    override init() {
           super.init()
           SKPaymentQueue.default().add(self) // Add transaction observer
           fetchProducts()
       }

    // Fetch products from the App Store
    func fetchProducts() {
        let productIdentifiers = Set(["com.meiapp.c2b.monthly", "com.meiapp.c2b.annual", "testproid"])
        productRequest = SKProductsRequest(productIdentifiers: productIdentifiers)
        productRequest?.start()
        productRequest?.delegate = self

    }

    // Purchase a product
    func purchaseProduct(_ product: SKProduct) {
        guard !purchaseInProgress else { return }
        purchaseInProgress = true

        let payment = SKPayment(product: product)
        SKPaymentQueue.default().add(payment)
    }

    // Restore purchases
    func restorePurchases() {
        SKPaymentQueue.default().restoreCompletedTransactions()
    }
    
    deinit {
           SKPaymentQueue.default().remove(self) // Remove observer
       }
}

// Extend IAPManager to conform to SKProductsRequestDelegate and SKPaymentTransactionObserver
extension IAPManager: SKProductsRequestDelegate, SKPaymentTransactionObserver, SKPaymentQueueDelegate {
    
    // Handle product fetching response
    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        DispatchQueue.main.async {
            self.products = response.products
//            
//            let product = response.products.map({ $0.productIdentifier.contains("monthly") }).
//            
//            
//            
//            transaction.payment.productIdentifier.contains("monthly") ? "monthly" : "annually"
//            
            print("response is \(response.products)")
        }
    }

    // Handle payment transaction updates
    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
        for transaction in transactions {
            switch transaction.transactionState {
            case .purchased:
                // Handle successful purchase
                handlePurchasedTransaction(transaction)
                SKPaymentQueue.default().finishTransaction(transaction)
                purchaseInProgress = false
                isTransactionSuccess = true
            case .failed:
                // Handle failed transaction
                if let error = transaction.error {
                    print("Error: \(error.localizedDescription)")
                    handleFailedTransaction(transaction)
                }
                SKPaymentQueue.default().finishTransaction(transaction)
                purchaseInProgress = false
                isTransactionSuccess = false
            case .restored:
                // Handle restored purchase
                SKPaymentQueue.default().finishTransaction(transaction)
                purchaseInProgress = false
                isTransactionSuccess = false
            default:
                break
            }
        }
    }

    // Handle restore completed transactions
    func paymentQueueRestoreCompletedTransactionsFinished(_ queue: SKPaymentQueue) {
        // Restore purchases if needed
        print("paymentQueueRestoreCompletedTransactionsFinished")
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
        return true
    }
}

extension IAPManager {
    // Handle successful purchase
      private func handlePurchasedTransaction(_ transaction: SKPaymentTransaction) {
          DispatchQueue.main.async {
              self.purchasedProductIdentifiers.insert(transaction.payment.productIdentifier)
              self.transaction = transaction
              SKPaymentQueue.default().finishTransaction(transaction)
          }
      }
    
      // Handle failed purchase
    private func handleFailedTransaction(_ transaction: SKPaymentTransaction) {
        if let error = transaction.error as? SKError {
            switch error.code {
            case .paymentCancelled:
                // User canceled the payment
                print("Purchase canceled by the user.")
           case .paymentInvalid:
               print("The payment was invalid. : \(error.localizedDescription)")
           case .paymentNotAllowed:
               print("Payments are not allowed on this device. : \(error.localizedDescription)")
           case .storeProductNotAvailable:
               print("The product is no longer available. : \(error.localizedDescription)")
           case .cloudServicePermissionDenied:
               print("User does not have permission to access the store. : \(error.localizedDescription)")
           default:
                // Other errors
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
     
}

extension IAPManager {
    func paymentQueueShouldShowPriceConsent(_ paymentQueue: SKPaymentQueue) -> Bool {
        print("paymentQueueShouldShowPriceConsent")
        return true
    }
    
    func request(_ request: SKRequest, didFailWithError error: any Error) {
        print("erro: \(error)")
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
