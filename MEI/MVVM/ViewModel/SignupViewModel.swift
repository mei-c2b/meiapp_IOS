//
//  SignupViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import Foundation

class SignupViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    
    func validate() -> Bool {
        var isValid: Bool = false
        if email.isEmpty {
            
        } else if password.isEmpty {
            
        } else {
            isValid = true
        }
        return isValid
    }
    
    private var alreadyHaveAccountAttributedString: AttributedString {
        let string = LocalizedText.already_have_an_account.localized() + LocalizedText.login.localized() + LocalizedText.now.localized()
        var attributedString = AttributedString(string)
        // 1
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.medium(size: 13.0)


        // 2
        if let range = attributedString.range(of: LocalizedText.login.localized()) {
            attributedString[range].foregroundColor = MeiColor.black
            attributedString[range].font = MeiFontMontserrat.semiBold(size: 13.0)

            attributedString[range].underlineStyle = .single
        }

        return attributedString
    }
        
    var signupAttributtedString: AttributedString {
        let string = LocalizedText.login.localized()
        var attributedString = AttributedString(string)
        var attributedString2 = AttributedString(LocalizedText.already_have_an_account.localized() + " ")
        var attributedString3 = AttributedString(" " + LocalizedText.now.localized() + ".")
        
        attributedString2.foregroundColor = MeiColor.black
        attributedString2.font = MeiFontMontserrat.medium(size: 13.0)
        
        attributedString3.foregroundColor = MeiColor.black
        attributedString3.font = MeiFontMontserrat.medium(size: 13.0)
        
        // 1
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.semiBold(size: 13.0)
        attributedString.underlineStyle = .single
        return (attributedString2 + attributedString + attributedString3)
    }
    
    func callSignupApi(compilation: @escaping (_ status: Bool) -> Void) {
//        Prefs.shared.isDeviceToken = "1234567890"
        compilation(true)
    }
}
