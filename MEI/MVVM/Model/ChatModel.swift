//
//  ChatModel.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation
//data

struct ChatModel: Codable {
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
    
