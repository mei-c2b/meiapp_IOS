//
//  BankDetailsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import Foundation

class BankDetailsViewModel: ObservableObject {
    
    @Published var bankDetails: [BankDetail] = []
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    
    func fetchBankDetails() {
        bankDetails = [BankDetail(id: "657347638", bank_name: "Stripe Test Bank", account_number: "10-12-00  ****  2312", isVerified: true)]
        print("Bank details count: \(bankDetails.count)")
    }
    
    func callCreateConnectedAccountApi(compilation: @escaping (_ status: Bool,_ accountLinkUrl: URL?) -> Void) {
        isLoading = true
        Task {
            
            let params: [String: Any] = ["email": Prefs.shared.isEmail, "country":"br"]
            
            APIServices.shared.callCreateConnectedAccount(parameters: params) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message
                    self?.isLoading = false
                    self?.showAlert = !((response?.statusCode ?? 0) == 200)
                    if response?.statusCode == 200 {
                        self?.callCreateAccountLinkApi(accountID: response?.account_id ?? "") { status, accountLinkUrl in
                            compilation(status, accountLinkUrl)
                        }
                    } else {
                        compilation(response?.statusCode == 200 ? true : false, nil)
                    }
                }
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error
                    self?.showAlert = true
                    compilation(false, nil)
                }
            }
        }
    }
    
    private func callCreateAccountLinkApi(accountID: String, compilation: @escaping (_ status: Bool,_ accountLinkUrl: URL?) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.callCreateAccountLink(accountID: accountID) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message
                    self?.isLoading = false
                    self?.showAlert = !((response?.statusCode ?? 0) == 200)
                    let urlString: String = response?.account_link ?? ""
                    let accountLinkUrl: URL? = URL(string: urlString)
                    compilation(response?.statusCode == 200 ? true : false, accountLinkUrl)
                }
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error
                    self?.showAlert = true
                    compilation(false, nil)
                }
            }
        }
    }
    
    func callStripeWebhookApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.callStripeWebhook { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message
                    self?.isLoading = false
                    self?.showAlert = !((response?.statusCode ?? 0) == 200)
                    compilation(response?.statusCode == 200 ? true : false)
                }
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error
                    self?.showAlert = true
                    compilation(false)
                }
            }
        }
    }
    
}
