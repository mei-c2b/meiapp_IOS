//
//  APIManager.swift
//  MEI
//
//  Created by Visions  IOS on 19/09/24.
//

import Alamofire
public typealias FailureMessage = String

public class APIManager {
  public static let shared = APIManager()
  
  func callPostAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Any>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
    
      guard let url = URLComponents(string: "\(serverURL)") else {
      failure("Invalid URL")
      return
    }
      
      
//      AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: headers).response { response in
//          switch response.result {
//          case .success:
//            success(response)
//          case let .failure(error):
//            failure(error.localizedDescription)
//          }
//      }

      
      print("parameters are \(parameters!)")
    // Network request
      AF.request(url, method: .post, parameters: parameters != nil ? parameters! : [:], encoding: JSONEncoding.prettyPrinted, headers: headers)
      .responseJSON { response in
          print("callGetAPI is \(response)")
        switch response.result {
        case .success:
          success(response)
        case let .failure(error):
          failure(error.localizedDescription)
        }
      }
  }
    
    func callGetAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Any>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
      guard var url = URLComponents(string: "\(serverURL)") else {
        failure("Invalid URL")
        return
      }
        
      // Network request
        AF.request(url, method: .get, parameters: nil, encoding: JSONEncoding.default, headers: headers)
        .responseJSON { response in
            print("callGetAPI is \(response)")

          switch response.result {
          case .success:
            success(response)
          case let .failure(error):
            failure(error.localizedDescription)
          }
        }
    }
    
    func callAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Any>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
      guard var url = URLComponents(string: "\(serverURL)") else {
        failure("Invalid URL")
        return
      }
        
      // Network request
        AF.request(url, method: .get, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
        .responseJSON { response in
          switch response.result {
          case .success:
            success(response)
          case let .failure(error):
            failure(error.localizedDescription)
          }
        }
    }


}
