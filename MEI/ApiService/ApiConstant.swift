//
//  ApiConstant.swift
//  MEI
//
//  Created by Visions  IOS on 19/09/24.
//

import SwiftUI

struct ServerURL {
    static let baseUrl = "https://meiapp-api.visionsdemo.com/api/"
    static let languages = baseUrl+"languages"
    static let login = baseUrl+"auth/login"
    static let signup = baseUrl+"auth/signup"
    static let profile = baseUrl+"auth/profile"
    static let logout = baseUrl+"auth/logout"
}

//MARK: Request
struct CreateSignupRequest: Codable {
    var email : String?
    var password : String?
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateLoginRequest: Codable {
    var username : String? //email
    var password : String?
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateChangeLanguageRequest: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateLanguageRequest: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreatePersonalDetailRequest: Codable {
    var company_name : String?
    var first_name : String?
    var last_name : String?
    var email : String?
    var password : String?
    var gender : String?
    var time_zone : String?
}

struct CreateVerifyEmailRequest: Codable {
    var token : String?
}

struct CreateLogoutRequest: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}


//MARK: Response
struct CreateSignupResponse: Codable {
    let status: Bool
    let statusCode: Int
    let message: String
}

struct CreateLoginResponse: Codable {
  var data: LoginModel
  var status: Bool
  var statusCode: Int
  var message: String
}

struct CreateChangeLanguageResponse: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateLanguageResponse: Codable {
    var data : [LanguageModel]?
    var status : Bool
    var statusCode : Int?
    var message : String?
}

struct CreateLogoutResponse: Codable {
    var time_zone : String?
    var fcm_token : String?
    var device_type : String?
    var language_id : Int?
    var ip_address : String?
}

struct CreateVerifyEmailResponse: Codable {
    var message : String?
    var status : Bool
    var statusCode : Int?
}
