//
//  RewardAndEarningsModel.swift
//  MEI
//
//  Created by Visions  IOS on 18/06/25.
//

import Foundation

// MARK: - ReferralInfo
struct ReferralInfo: Codable {
    let id, totalPointsEarned, pointsAwarded, pointsBalance: Int?
    let referralLogs: [ReferralLog]?
 //
    enum CodingKeys: String, CodingKey {
        case id
        case totalPointsEarned = "total_points_earned"
        case pointsAwarded = "points_awarded"
        case pointsBalance = "points_balance"
        case referralLogs = "referral_logs"
    }
}

// MARK: - ReferralLog
struct ReferralLog: Codable {
    let id: Int
    let firstName, lastName, subscriptionType: String?
    let points: Int
    let profileImg: String?
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id
        case firstName = "first_name"
        case lastName = "last_name"
        case subscriptionType = "subscription_type"
        case points
        case profileImg = "profile_img"
        case createdAt = "created_at"
    }
}
