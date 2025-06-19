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
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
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
        isLoading = true
        Task {
            let requestDict = loginParams(request: CreateLoginRequest(username: email.lowercased(), password: password, time_zone: "\(TimeZone.current.identifier)".lowercased(), fcm_token:  AppData.shared.fcmToken, device_type: "iOS", language_id: Prefs.shared.isSelectedAppLanguage.id, ip_address: "0.0.0.0"))
            
//            ["fcm_token": "testv", "username": "h@g.com", "password": "Testgshs", "time_zone": "asia/kolkata", "language_id": "1", "ip_address": "0.0.0.0", "device_type": "iOS"]
            
            APIServices.shared.callCreateLogin(parameters: requestDict) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        if let data = response?.data {
                            Prefs.shared.isEmail = self?.email.lowercased() ?? ""
                            Prefs.shared.isUserID = data.user_id
                            Prefs.shared.isFirstName = data.first_name ?? ""
                            Prefs.shared.isLastName = data.last_name ?? ""
                            Prefs.shared.isAccessToken = data.access_token
                            Prefs.shared.isAccessTokenType = data.token_type
                            Prefs.shared.isSendPushNotification = data.send_push_notification ?? false
                            Prefs.shared.isSendEmailNotification = data.send_mail_notification ?? false
                            Prefs.shared.isCurrencySymbol = data.currency_symbol ?? ""
                            Prefs.shared.isFCMToken = AppData.shared.fcmToken
                            Prefs.shared.isFCMToken = AppData.shared.fcmToken
                            Prefs.shared.isAddressCountry = data.address_country ?? ""
                            Prefs.shared.isReferralCode = data.referral_code ?? ""
                            if let profileImage = data.profile_img { Prefs.shared.isProfileImage = profileImage }
                        }
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                }
                compilation(false)
            }
        }
    }
    
    //Request
//    private func loginParams(request: CreateLoginRequest) -> [String:Any] {
//        var param: [String:Any] = [:]
//        param["username"] = request.username
//        param["password"] = request.password
//        param["time_zone"] = request.time_zone?.lowercased()
//        param["fcm_token"] = request.fcm_token
//        param["device_type"] = request.device_type
//        param["language_id"] = request.language_id
//        param["ip_address"] = request.ip_address
//
//        return param
//    }
    
    private func loginParams(request: CreateLoginRequest) -> [String:String] {
        var param: [String:String] = [:]
        param["username"] = request.username ?? ""
        param["password"] = request.password ?? ""
        param["time_zone"] = request.time_zone ?? ""
        param["fcm_token"] = request.fcm_token ?? ""
        param["device_type"] = request.device_type ?? ""
        param["language_id"] = "\(request.language_id ?? 0)"
        param["ip_address"] = request.ip_address ?? ""
        return param
    }
    
}

