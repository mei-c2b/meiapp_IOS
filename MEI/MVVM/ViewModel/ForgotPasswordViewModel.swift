//
//  ForgotPasswordViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import Foundation

class ForgotPasswordViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    func callForgotPasswordApi(compilation: @escaping (_ status: Bool,_ message: String) -> Void) {
        Task {
            isLoading = true
//            let params = CreateForgotPasswordRequest(email: email)
            let requestDict = ["email": email, "language_id": Prefs.shared.isSelectedAppLanguage.id]
            
            APIServices.shared.callCreateForgotPassword(parameters: requestDict) { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                }
                compilation(response?.statusCode == 200, response?.message ?? "")
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                }
                compilation(false, error)
            }
        }
    }
}
