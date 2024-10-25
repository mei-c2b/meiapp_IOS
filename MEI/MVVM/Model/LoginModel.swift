//
//  LoginModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/09/24.
//

import Foundation

struct LoginModel: Codable {
    var access_token: String
    var token_type: String
    var send_push_notification: Bool?
    var first_name: String?
    var last_name: String?
    var user_id: Int
}
