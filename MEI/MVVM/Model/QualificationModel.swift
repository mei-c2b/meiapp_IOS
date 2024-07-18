//
//  QualificationModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import Foundation

struct Qualification {
    let id: String
    let message: String
    let creation_date: String
    
    init(id: String, message: String, creation_date: String) {
        self.id = id
        self.message = message
        self.creation_date = creation_date
    }
}
