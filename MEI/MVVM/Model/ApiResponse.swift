//
//  ApiResponse.swift
//  MEI
//
//  Created by Visions  IOS on 20/09/24.
//

//import Foundation
//
//struct ApiResponse {
//    let data: Any
//    let status: Bool
//    let statusCode: String
//    let message: String
//}
//
////MARK: Common Api Response Model
//struct QDResponse <T> : Decodable where T: Decodable {
//    private var statusStr :Bool?
//    
//    
//    var status: Status {
//        if statusStr == true {
//            return .success
//        }
//        return .failed
//    }
//    
//    private var messageString: String?
//    var message: String {
//        if let messageString = messageString {
//            return messageString
//        } else {
//            return "generic error"
//        }
//    }
//    
//    private(set) var data: T?
//    var session_expire:Int?
//    enum CodingKeys: String, CodingKey {
//        case statusStr = "status"
//        case messageString = "message"
//        case data = "data"
//        case session_expire = "session_expire"
//
//    }
//    
//    init() {
//        self.statusStr = false
//        self.messageString = "generic error"
//        self.data = nil
//        self.session_expire = nil
//
//    }
//    
//    enum Status {
//        case success
//        case failed
//    }
//    
//}
//
