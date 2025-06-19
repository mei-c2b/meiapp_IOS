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
    var currency_id: Int?
    var currency_code: String?
    var currency_symbol: String?
    var currency: CurrencyModel?
    var document_session_id: String?
    var profile_img: String?
    var address_country: String?
    var send_mail_notification: Bool?
    
    var supplier_id: Int?
    var referral_code: String?
    
}

struct CurrencyModel: Codable {
    var id: Int?
    var code: String?
    var symbol: String?
}
