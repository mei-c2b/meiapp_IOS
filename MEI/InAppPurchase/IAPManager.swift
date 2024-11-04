//
//  IAPManager.swift
//  MEI
//
//  Created by Visions  IOS on 30/10/24.
//
//import Foundation
//import StoreKit
//
//class IAPManager: ObservableObject, SKProductsRequestDelegate {
//    
//    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
//        
//    }
//    
//   
//    
//    var description: String
//    
//    @Published var products: [SKProduct] = []
//    private var request: SKProductsRequest?
//    
//    func fetchProducts() {
//        let identifiers: Set<String> = ["your_product_id"] // Replace with your product IDs
//        request = SKProductsRequest(productIdentifiers: identifiers)
//        request?.delegate = self
//        request?.start()
//    }
//
//}
//
////extension IAPManager: SKProductsRequestDelegate {
////    
////    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
////        self.products = response.products
////    }
////    
////}
//
//class IAPManagesr: NSObject, SKPaymentTransactionObserver {
//    override init() {
//        super.init()
//        SKPaymentQueue.default().add(self)
//    }
//    
//    func purchase(product: SKProduct) {
//        let payment = SKPayment(product: product)
//        SKPaymentQueue.default().add(payment)
//    }
//
//    func completeTransaction(transaction: SKPaymentTransaction) {
//        // Handle successful transaction
//        SKPaymentQueue.default().finishTransaction(transaction)
//    }
//
//    func failedTransaction(transaction: SKPaymentTransaction) {
//        // Handle failed transaction
//        SKPaymentQueue.default().finishTransaction(transaction)
//    }
//
//    func restorePurchases() {
//        SKPaymentQueue.default().restoreCompletedTransactions()
//    }
//
//
//    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
//        for transaction in transactions {
//            switch transaction.transactionState {
//            case .purchased:
//                completeTransaction(transaction: transaction)
//            case .failed:
//                failedTransaction(transaction: transaction)
//            case .restored:
//                // Handle restore
//                SKPaymentQueue.default().finishTransaction(transaction)
//            default:
//                break
//            }
//        }
//    }
//}


import StoreKit

class Store: ObservableObject {
    
    @Published var purchasedNonConsumables = [Product]()
    
    private var productIDs = ["com.MEI.Demo.monthly"]
    
    @Published var products = [Product]()
    
    init() {
        Task {
            await requestProducts()
        }
    }
    
    @MainActor
    func requestProducts() async {
        do {
            
            products = try await Product.products(for: productIDs)
        } catch {
            
            print(error)
        }
    }
    
    @MainActor
    func purchase(_ product: Product) async throws -> Transaction? {
        
      let result =
        try await product.purchase()
      switch result {
          
        case .success(.verified(let transaction)):
          
          purchasedNonConsumables.append(product)
          
          await transaction.finish()
          return transaction
        default:
          return nil
      }
    }
    
}
