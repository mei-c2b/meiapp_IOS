//
//  ReviewModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import Foundation

struct Review: Codable {
    let id: Int?
    let booking_id: Int?
    let review_text: String?
    let rating_value: Int?
}
