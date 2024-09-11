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
            Setting(title: LocalizedText.account.localized(), subTitle: LocalizedText.account_setting_and_login.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.change_language.localized(), subTitle: LocalizedText.change_app_language.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.bank_account_details.localized(), subTitle: LocalizedText.add_change_bank_details.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.push_notifications.localized(), subTitle: LocalizedText.set_up_push_notifications.localized(), rightImage: .iconRightArrow, showToggle: true, toggleStatus: false),
            Setting(title: LocalizedText.disputes.localized(), subTitle: LocalizedText.view_disputes_conversation.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.faqs.localized(), subTitle: LocalizedText.frequently_asked_questions.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.privacy_policy.localized(), subTitle: LocalizedText.view_privacy_policy.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.terms_and_conditions.localized(), subTitle: LocalizedText.view_terms_and_conditions.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.logout.localized(), subTitle: LocalizedText.in_case_you_want_to_switch_account.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false),
            Setting(title: LocalizedText.delete_account.localized(), subTitle: LocalizedText.delete_your_account.localized(), rightImage: .iconRightArrow, showToggle: false, toggleStatus: false)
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
