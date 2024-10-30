//
//  ChatList.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation
//data

struct ChatList: Codable {
    let conversation_id: Int
    let status: String
    let created_at: String
    let user_name: String
    let profile_img: String
    let user_id: Int
    let last_message: LastMessage?
}

struct LastMessage: Codable {
    let id: Int
    let conversation_id: Int
    let sender_id: Int
    let body: String
    let message_status: String
    let attach_doc: String
    let created_at: String
}

struct ChatModel: Codable {
    let booking_id: Int
    let conversation_id: Int
    let conversation_status: String
    let created_at: String
    let sender_id: Int
    let sender_status: String
    let user_name: String?
    let user_profile_image: String?
    let participants: [Int]
    var messages: [Chat]
}


struct DisputeChatModel: Codable {
    let booking_id: Int
    let conversation_id: Int
    let conversation_status: String
    let created_at: String
    let sender_id: Int
    let sender_status: String
    let order_number: String
    let reason: String
    let participants: [Int]
    let messages: [Chat]
}


struct Chat: Codable {
    let attach_doc: String
    let body: String
    let conversation_id: Int
    let created_at: String
    let id: Int
    let message_status: String
    let sender_id: Int
}

struct DisputeChatList: Codable {
    let id: Int
    let booking_id: Int
    let order_number: String
    let dispute_type_id: Int
    let dispute_reason: String
    let dispute_status: String
    let created_by: Int
}

struct ChatUploadFile: Codable {
    let path: String
}
