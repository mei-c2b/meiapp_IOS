//
//  SettingsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 24/07/24.
//

import SwiftUI

class SettingsViewModel: ObservableObject {
    
    @Published var settings : [Setting] = []
    
    func fetchSettings() {
        settings = [
            Setting(title: LocalizedText.account, subTitle: LocalizedText.account_setting_and_login, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.change_language, subTitle: LocalizedText.change_app_language, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.bank_account_details, subTitle: LocalizedText.add_change_bank_details, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.push_notifications, subTitle: LocalizedText.set_up_push_notifications, rightImage: .iconRightArrow, showToggle: true, toggleStatus: false),
            Setting(title: LocalizedText.dispute, subTitle: LocalizedText.view_disputes_conversation, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.faqs, subTitle: LocalizedText.frequently_asked_questions, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.privacy_policy, subTitle: LocalizedText.view_privacy_policy, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.terms_and_conditions, subTitle: LocalizedText.view_terms_and_conditions, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.logout, subTitle: LocalizedText.in_case_you_want_to_switch_account, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.delete_account, subTitle: LocalizedText.delete_your_account, rightImage: .iconRightArrow, showToggle: false, toggleStatus: false)
        ]
    }
    
    func callLogoutAccountApi(compilation: @escaping (_ status: Bool) -> Void) {
        Prefs.shared.isDeviceToken = ""
        compilation(true)
    }
    
    func callDeleteAccountApi(compilation: @escaping (_ status: Bool) -> Void) {
        Prefs.shared.isDeviceToken = ""
        compilation(true)
    }
    
}
