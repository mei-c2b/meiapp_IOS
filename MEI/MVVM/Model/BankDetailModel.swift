//
//  BankDetailModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import SwiftUI

//struct BankDetail {
//    let id: String
//    let bank_name: String
//    let account_number: String
//    let isVerified: Bool
//    
//    init(id: String, bank_name: String, account_number: String, isVerified: Bool) {
//        self.id = id
//        self.bank_name = bank_name
//        self.account_number = account_number
//        self.isVerified = isVerified
//    }
//}

struct BankAccountDetails : Codable {
    let status: String
    let account_id: String
    let missing_info: [String]
    let bank_info: [BankInfo]
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.status = try container.decode(String.self, forKey: .status)
        self.account_id = try container.decode(String.self, forKey: .account_id)
        self.missing_info = try container.decode([String].self, forKey: .missing_info)
        self.bank_info = try container.decode([BankInfo].self, forKey: .bank_info)
    }
}

struct BankInfo : Codable {
    let bank_name: String
    let last_four: Int
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bank_name = try container.decode(String.self, forKey: .bank_name)
        self.last_four = try Int(container.decode(String.self, forKey: .last_four)) ?? 0
    }
}

//https://meiapp-api.visionsdemo.com/api/onboarding-status/acct_1QARWSE3ZU4BICFf //account_id
//https://meiapp-api.visionsdemo.com/api/fetch-account-details/acct_1QARWSE3ZU4BICFf //account_id
//{
//  "id": "acct_1QARWSE3ZU4BICFf",
//  "bank_info": [
//    {
//      "id": "ba_1QARZsE3ZU4BICFfrON60odO",
//      "object": "bank_account",
//      "account": "acct_1QARWSE3ZU4BICFf",
//      "account_holder_name": null,
//      "account_holder_type": null,
//      "account_type": null,
//      "available_payout_methods": [
//        "standard"
//      ],
//      "bank_name": "STRIPE TEST BANK",
//      "country": "BR",
//      "currency": "brl",
//      "default_for_currency": true,
//      "fingerprint": "HefAW1htCEBiwtHw",
//      "future_requirements": {
//        "currently_due": [],
//        "errors": [],
//        "past_due": [],
//        "pending_verification": []
//      },
//      "last4": "1234",
//      "metadata": {},
//      "requirements": {
//        "currently_due": [],
//        "errors": [],
//        "past_due": [],
//        "pending_verification": []
//      },
//      "routing_number": "110-0000",
//      "status": "new"
//    }
//  ]
//}
