//
//  PaymentModel.swift
//  MEI
//
//  Created by Visions  IOS on 06/02/25.
//



import Foundation

// Model for In-App Purchase Information (like subscription details)
struct InAppPurchaseInfo: Codable {
    let quantity: String
    let product_id: String
    let transaction_id: String
    let original_transaction_id: String
    let purchase_date: String
    let purchase_date_ms: String
    let purchase_date_pst: String
    let original_purchase_date: String
    let original_purchase_date_ms: String
    let original_purchase_date_pst: String
    let is_trial_period: String
    let is_in_intro_offer_period: String
//    let auto_renew_status: String?
    let expires_date: String
    let expires_date_ms: String
    let expires_date_pst: String
    let web_order_line_item_id: String
//    let is_upgraded: Bool
}


//"pending_renewal_info" =     (
//            {
//        "auto_renew_product_id" = "com.meiapp.c2b.monthly";
//        "auto_renew_status" = 0;
//        "expiration_intent" = 1;
//        "is_in_billing_retry_period" = 0;
//        "original_transaction_id" = 2000000849607471;
//        "product_id" = "com.meiapp.c2b.monthly";
//    },
//            {
//        "auto_renew_product_id" = "com.meiapp.c2b.annual";
//        "auto_renew_status" = 0;
//        "expiration_intent" = 2;
//        "is_in_billing_retry_period" = 0;
//        "original_transaction_id" = 2000000843106909;
//        "product_id" = "com.meiapp.c2b.annual";
//    }
//);

// Model for Pending Renewal Information
struct PendingRenewalInfo: Codable {
    let auto_renew_product_id: String
    let auto_renew_status: String
    let expiration_intent: String
    let is_in_billing_retry_period: String
    let original_transaction_id: String
    let product_id: String
}

// Model for the Receipt Validation Response
struct ReceiptValidationResponse: Codable {
    let status: Int
    let environment: String
    let receipt: ReceiptDetails
    let pending_renewal_info: [PendingRenewalInfo]
    let latest_receipt_info: [InAppPurchaseInfo]
    
    // Submodel for the receipt details
    struct ReceiptDetails: Codable {
        let bundle_id: String
        let application_version: String
        let receipt_type: String
        let receipt_creation_date: String
        let receipt_creation_date_ms: String
        let receipt_creation_date_pst: String
        let request_date: String
        let request_date_ms: String
        let request_date_pst: String
        let original_purchase_date: String
        let original_purchase_date_ms: String
        let original_purchase_date_pst: String
        let in_app: [InAppPurchaseInfo]
    }
}

struct TransactionIDResponse : Codable {
    let is_supplier_transaction: Bool
}


struct SubscriptionOption: Codable {
    let annually: String
    let monthly: String
    
    enum CodingKeys: String, CodingKey {
      case annually = "annual_subscription_product_id"
      case monthly = "monthly_subscription_product_id"
    }
    
}
