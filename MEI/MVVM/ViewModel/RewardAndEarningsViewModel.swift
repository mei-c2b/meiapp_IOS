//
//  RewardAndEarningsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 05/05/25.
//

import Foundation
import Alamofire

class RewardAndEarningsViewModel: ObservableObject {
    
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var referralInfo: ReferralInfo?
    @Published var showingAlert: Bool = false
    
    func getReferalInfo(compilation: @escaping (_ status: Bool,_ message: String) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.callReferralInfo() { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    self.referralInfo = response?.data
                }
                compilation(response?.statusCode == 200, response?.message ?? "")
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = LocalizedText.something_went_wrong.localized()
                    self.showingAlert = true
                }
                compilation(false, LocalizedText.something_went_wrong.localized())
            }
        }
    }
    
}

//!@#$%@123@viS
