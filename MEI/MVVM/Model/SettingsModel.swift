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

