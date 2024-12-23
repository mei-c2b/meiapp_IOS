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
    let last_message: LastMessage? // before use
//    let last_message: String

    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conversation_id = try container.decode(Int.self, forKey: .conversation_id)
        self.created_at = try container.decode(String.self, forKey: .created_at)
//        self.last_message = try container.decode(String?.self, forKey: .last_message) ?? "" //null issue fixed with optional value and formate issue fixed
        self.last_message = try container.decodeIfPresent(LastMessage.self, forKey: .last_message)
        self.profile_img = try container.decode(String?.self, forKey: .profile_img) ?? "" //null issue fixed with optional value
        self.status = try container.decode(String.self, forKey: .status)
        self.user_id = try container.decode(Int.self, forKey: .user_id)
        self.user_name = try container.decode(String.self, forKey: .user_name)
    }
    
    init(conversation_id: Int, created_at: String, last_message: LastMessage?, profile_img: String, status: String, user_id: Int, user_name: String) {
        self.conversation_id = conversation_id
        self.created_at = created_at
        self.last_message = last_message
        self.profile_img = profile_img
        self.status = status
        self.user_id = user_id
        self.user_name = user_name
    }
    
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
    let booking_id: Int?
    let conversation_id: Int
    let conversation_status: String
    let created_at: String
    let sender_id: Int
    let sender_status: String
    let user_name: String?
    let user_profile_image: String?
    var participants: [Int]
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
    var participants: [Int]
    var messages: [Chat]
}


struct Chat: Codable {
    let attach_doc: String
    let body: String
    let conversation_id: Int
    let created_at: String
    let id: Int
    let message_status: String
    let sender_id: Int
    let sender_name: String
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.attach_doc = try container.decode(String?.self, forKey: .attach_doc) ?? ""
        self.body = try container.decode(String.self, forKey: .body)
        self.conversation_id = try container.decode(Int.self, forKey: .conversation_id)
        self.created_at = try container.decode(String.self, forKey: .created_at)
        self.id = try container.decode(Int.self, forKey: .id)
        self.message_status = try container.decode(String.self, forKey: .message_status)
        self.sender_id = try container.decode(Int.self, forKey: .sender_id)
        self.sender_name = try container.decode(String.self, forKey: .sender_name)
    }
    
    init(attach_doc: String, body: String, conversation_id: Int, created_at: String, id: Int, message_status: String, sender_id: Int, sender_name: String) {
        self.attach_doc = attach_doc
        self.body = body
        self.conversation_id = conversation_id
        self.created_at = created_at
        self.id = id
        self.message_status = message_status
        self.sender_id = sender_id
        self.sender_name = sender_name
    }
    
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
