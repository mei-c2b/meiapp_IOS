//
//  LoginViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 08/07/24.
//

import Foundation

class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    
    private var dontHaveAccountAttributedString: AttributedString {
        let string = LocalizedText.dontHaveAccount.localized()
        var attributedString = AttributedString(string)
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.medium(size: 13.0)

        if let range = attributedString.range(of: LocalizedText.sign_up.localized()) {
            attributedString[range].foregroundColor = MeiColor.black
            attributedString[range].font = MeiFontMontserrat.semiBold(size: 13.0)

            attributedString[range].underlineStyle = .single
        }

        return attributedString
    }
    
    var signupAttributtedString: AttributedString {
        let string = LocalizedText.sign_up.localized()
        var attributedString = AttributedString(string)
        var attributedString2 = AttributedString(LocalizedText.don_not_have_an_account.localized() + " ")
        var attributedString3 = AttributedString(" " + LocalizedText.now.localized())
        // 1
        
        attributedString2.foregroundColor = MeiColor.black
        attributedString2.font = MeiFontMontserrat.medium(size: 13.0)
        
        attributedString3.foregroundColor = MeiColor.black
        attributedString3.font = MeiFontMontserrat.medium(size: 13.0)
        
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.semiBold(size: 13.0)
        attributedString.underlineStyle = .single
        return (attributedString2 + attributedString + attributedString3)
    }
    
    func callLoginApi(compilation: @escaping (_ status: Bool) -> Void) {
        Prefs.shared.isDeviceToken = "1234567890"
        compilation(true)
    }
}
