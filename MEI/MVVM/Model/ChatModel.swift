//
//  ChatModel.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation

struct Chat {
    let id: String
    let image: String
    let chat_title: String
    let chat_message: String
    let creation_date: String
    
    init(id: String, image: String, chat_title: String, chat_message: String, creation_date: String) {
        self.id = id
        self.image = image
        self.chat_title = chat_title
        self.chat_message = chat_message
        self.creation_date = creation_date
    }
}
