//
//  ForgotPasswordViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import Foundation

class ForgotPasswordViewModel: ObservableObject {
    @Published var email: String = ""
    
    func callForgotPasswordApi(compilation: @escaping (_ status: Bool) -> Void) {
        compilation(true)
    }
}
