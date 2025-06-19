//
//  SettingsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 24/07/24.
//

import SwiftUI

class SettingsViewModel: ObservableObject {

    @Published var isDisableVerifyYourIdentity = false
    @Published var isLoading = false
    @Published var showAlert = false
    @Published var showVerification = false
    @Published var errorMessage: String = ""
    @Published var settings : [Setting] = []
    @Published var guestSettings : [Setting] = []
    private var stripeInfo: UpdateSupplierStripeModel?
    
    func fetchSettings() {
        settings = [
//            Setting(title: "Payment IAP", subTitle: "Full Processing", rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.account.localized(), subTitle: LocalizedText.account_setting_and_login.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.change_language.localized(), subTitle: LocalizedText.change_app_language.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.verify_your_identity.localized(), subTitle: LocalizedText.add_change_identity_details.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
//            Setting(title: LocalizedText.bank_account_details.localized(), subTitle: LocalizedText.add_change_bank_details.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.push_notifications.localized(), subTitle: LocalizedText.set_up_push_notifications.localized(), rightImage: .iconRightArrow, showToggle: true, toggleStatus: false),
            Setting(title: LocalizedText.emails_messages.localized(), subTitle: LocalizedText.enable_disable_order_email_messages.localized(), rightImage: .iconRightArrow, showToggle: true, toggleStatus: false),
//            Setting(title: LocalizedText.disputes.localized(), subTitle: LocalizedText.view_disputes_conversation.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.refer_and_earn.localized(), subTitle: LocalizedText.view_refer_and_earn.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.reward_and_earnings.localized(), subTitle: LocalizedText.view_rewards_and_earning.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.faqs.localized(), subTitle: LocalizedText.frequently_asked_questions.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.privacy_policy.localized(), subTitle: LocalizedText.view_privacy_policy.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.subscription.localized(), subTitle: LocalizedText.manage_your_subscription.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.restore.localized(), subTitle: LocalizedText.manage_your_subscription.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.terms_and_conditions.localized(), subTitle: LocalizedText.view_terms_and_conditions.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.logout.localized(), subTitle: LocalizedText.in_case_you_want_to_switch_account.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.delete_account.localized(), subTitle: LocalizedText.delete_your_account.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false)
        ]
    }
    
    func fetchGuestSettings() {
        guestSettings = [
            Setting(title: LocalizedText.change_language.localized(), subTitle: LocalizedText.change_app_language.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.faqs.localized(), subTitle: LocalizedText.frequently_asked_questions.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.privacy_policy.localized(), subTitle: LocalizedText.view_privacy_policy.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.terms_and_conditions.localized(), subTitle: LocalizedText.view_terms_and_conditions.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.login.localized(), subTitle: LocalizedText.login_required.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
        ]
    }
    
    func callLogoutAccountApi(compilation: @escaping (_ status: Bool,_ message: String) -> Void) {
        DispatchQueue.main.async {
            self.isLoading = true
        }
        Task {
            let requestDict = logoutParams(request: CreateLogoutRequest(time_zone: "\(TimeZone.current.identifier)", fcm_token: "", device_type: Constant.deviceType, language_id: Prefs.shared.isSelectedAppLanguage.id, ip_address: "0.0.0.0"))
            APIServices.shared.callCreateSignup(parameters: requestDict) { response in
                DispatchQueue.main.async {
                    self.errorMessage = response?.message ?? ""
                    self.isLoading = false
                }
                if let response = response {
                    print(response)
                    if response.statusCode == 200 {
                        Prefs.shared.isAccessToken = ""
                        Prefs.shared.isAccessTokenType = ""
                    }
                    compilation(response.statusCode == 200 ? true : false, response.message ?? "")
                }
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                }
                compilation(false, error)
            }
        }
    }
    
    func callDeleteAccountApi(compilation: @escaping (_ status: Bool,_ message: String) -> Void) {
        DispatchQueue.main.async {
            self.isLoading = true
        }
        Task {
            
            APIServices.shared.callDeleteAccountApi { response in
                DispatchQueue.main.async {
                    self.errorMessage = response?.message ?? ""
                    self.isLoading = false
                    if response?.statusCode != 200 {
                        self.showAlert = true
                    }
                }
                
                if let response = response {
                    print(response)
                    if response.statusCode == 200 {
                        Prefs.shared.isAccessToken = ""
                        Prefs.shared.isAccessTokenType = ""
                    }
                    compilation(response.statusCode == 200 ? true : false, response.message ?? "")
                }
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async {
                    self.errorMessage = error
                    self.isLoading = false
                }
                compilation(false, error)
            }
        }
    }
    
    //Request
    private func logoutParams(request: CreateLogoutRequest) -> [String:Any] {
        var param: [String:Any] = [:]
        param["time_zone"] = request.time_zone
        param["fcm_token"] = request.fcm_token
        param["device_type"] = request.device_type
        param["language_id"] = request.language_id
        param["ip_address"] = request.ip_address
        return param
    }
    
//    func callUpdatePushNotificationApi(toggle: Bool, compilation: @escaping (_ status: Bool) -> Void) { //old method for handle notification on/Off
//        DispatchQueue.main.async {
//            self.isLoading = true
//        }
//        Task {
//            APIServices.shared.callUpdatePushNotification(status: toggle) { response in
//                DispatchQueue.main.async {
//                    self.errorMessage = response?.message ?? ""
//                    self.isLoading = false
//                    self.showAlert = true
//                    if response?.statusCode == 200 {
//                        Prefs.shared.isSendPushNotification = toggle
//                    }
//                }
//                compilation(response?.statusCode == 200 ? true : false)
//            }
//            failure: { error in
//                print(error)
//                DispatchQueue.main.async {
//                    self.errorMessage = error
//                    self.isLoading = false
//                    self.showAlert = true
//                }
//                compilation(false)
//            }
//        }
//    }
       func getUpdateSupplierStripe(compilation: @escaping (_ status: Bool) -> Void) {
        DispatchQueue.main.async {
            self.isLoading = true
        }
        Task {
            APIServices.shared.getUpdateSupplierStripe() { response in
                DispatchQueue.main.async {
                    self.errorMessage = response?.message ?? ""
                    self.isLoading = false
                    self.stripeInfo = response?.data
                    self.showVerification = response?.data?.is_user_profile_complete ?? false
                    self.showAlert = !(response?.statusCode == 200)
                    
                 
                    if self.getVerificationStatusText().2 == .approved {
                        self.isDisableVerifyYourIdentity = true
                    } else {
                        self.isDisableVerifyYourIdentity = false
                    }
                    
                    compilation(response?.statusCode == 200 ? true : false)
                }
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async {
                    self.errorMessage = error
                    self.isLoading = false
                    self.showAlert = true
                    compilation(false)
                }
            }
        }
    }
    
    func getStipeStatusText() -> (String, Color) {
        if let stripeVerificationStatus = stripeInfo?.stripe_verification_status {
            if stripeVerificationStatus == BankDetailsVerifiedStatus.unverified.rawValue {
                return (LocalizedText.unverified.localized(), MeiColor.red)
            } else if stripeVerificationStatus == BankDetailsVerifiedStatus.verified.rawValue {
                return (LocalizedText.verified.localized(), MeiColor.green)
            } else {
                return (LocalizedText.pending.localized(), MeiColor.yellow)
            }
        } else {
            return (LocalizedText.action_required.localized(), MeiColor.red)
        }
    } 
    
    
    func getVerificationStatusText() -> (String, Color, UserVerificationStatus) {
        if let stripeVerificationStatus = stripeInfo?.user_document_status?.lowercased() {
            if stripeVerificationStatus == "Incomplete".lowercased() {
                return (LocalizedText.action_required.localized(), MeiColor.red, .incomplete)
            } else if stripeVerificationStatus == "Rejected".lowercased() {
                return (LocalizedText.rejected.localized(), MeiColor.red, .rejected)
            }else if stripeVerificationStatus == "Approved".lowercased() {
                return (LocalizedText.approved.localized(), MeiColor.green, .approved)
            }else if stripeVerificationStatus == "Pending".lowercased() {
                return (LocalizedText.pending.localized(), MeiColor.yellow, .pending)
            } else {
                return (stripeVerificationStatus, MeiColor.yellow, .unknown)
            }
        } else {
            return (LocalizedText.get_verified.localized(), MeiColor.red,.action_required) //action_required
        }
    }
    
    func callUpdateEmailOrPushNotificationApi(pushNotification: Bool, emailNotification: Bool, updateEmail: Bool, compilation: @escaping (_ status: Bool) -> Void) {
        compilation(true)
        DispatchQueue.main.async {
            self.isLoading = true
        }
        Task {
            APIServices.shared.callUpdateEmailOrPushNotification(push: pushNotification, email: emailNotification) { response in
                DispatchQueue.main.async {
                    self.errorMessage = response?.message ?? ""
                    self.isLoading = false
                    self.showAlert = true
                    if response?.statusCode == 200 {
                        if updateEmail {
                            Prefs.shared.isSendEmailNotification = emailNotification
                        } else {
                            Prefs.shared.isSendPushNotification = pushNotification
                        }
                    }
                }
                compilation(response?.statusCode == 200 ? true : false)
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async {
                    self.errorMessage = error
                    self.isLoading = false
                    self.showAlert = true
                }
                compilation(false)
            }
        }
    }
    
}
