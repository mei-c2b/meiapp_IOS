//
//  BankDetailsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import Foundation

class BankDetailsViewModel: ObservableObject {
    
    @Published var bankDetails: [BankDetail] = []
    
    func fetchBankDetails() {
        bankDetails = [BankDetail(id: "657347638", bank_name: "Stripe Test Bank", account_number: "10-12-00  ****  2312", isVerified: true)]
        print("Bank details count: \(bankDetails.count)")
    }
    
}
