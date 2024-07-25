//
//  BankDetailModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import SwiftUI

struct BankDetail {
    let id: String
    let bank_name: String
    let account_number: String
    let isVerified: Bool
    
    init(id: String, bank_name: String, account_number: String, isVerified: Bool) {
        self.id = id
        self.bank_name = bank_name
        self.account_number = account_number
        self.isVerified = isVerified
    }
}
