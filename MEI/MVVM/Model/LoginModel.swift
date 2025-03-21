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
}

struct CurrencyModel: Codable {
    var id: Int?
    var code: String?
    var symbol: String?
}

//"access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbWFpbCI6ImRhdmlkMkB5b3BtYWlsLmNvbSIsInN0YXR1cyI6IkFwcHJvdmVkIiwiZXhwIjoxNzMyMTA1OTI2fQ.puVgUtFYmntr1CSbOJWsifmhvBZyFbxDvKSBwL8UjrQ",
// "token_type": "bearer",
// "first_name": "Davinder",
// "last_name": "Kumar",
// "send_push_notification": true,
// "user_id": 6,
// "profile_img": "static/users/profile_ae2d15c2-e7f5-480e-95aa-0521e705b5da.png",
// "currency_id": 18,
// "currency_code": "INR",
// "currency_symbol": "₹",
// "address_country": "India"
