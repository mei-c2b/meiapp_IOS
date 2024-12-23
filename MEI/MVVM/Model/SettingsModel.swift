//
//  SettingsModel.swift
//  MEI
//
//  Created by Visions  IOS on 24/07/24.
//

import SwiftUI

struct Setting {
    
    let title: String
    let subTitle: String
    let rightImage: ImageResource
    let showToggle: Bool
    var toggleStatus: Bool
    
    init(title: String, subTitle: String, rightImage: ImageResource, showToggle: Bool, toggleStatus: Bool) {
        self.title = title
        self.subTitle = subTitle
        self.rightImage = rightImage
        self.showToggle = showToggle
        self.toggleStatus = toggleStatus
    }
   
}


struct UpdateSupplierStripeModel : Codable {
    let user_id: Int?
    let status: String?
    let stripe_account_id: String?
    let stripe_verification_status: String?
    var updated_at: String?
    var rejection_reason: String?
    var id: Int?
    var stripe_bank_account_id: String?
    var created_at: String?
    var deleted_at: String?
}
