//
//  ReviewModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import Foundation

struct ReviewData: Codable {
    let image: String?
    let name: String?
    let reviews: [Review]?
    let total_avg_reviews: Double?
}

struct Review: Codable {
    var id: Int?
    let booking_id: Int?
    let review_text: String?
    let first_name: String?
    let last_name: String?
    let profile_img: String?
    let rating_value: Double?
    
    let created_at: String?
}


