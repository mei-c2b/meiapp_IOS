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
          print("callPostAPI is \(response)")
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
        AF.request(url, method: .get, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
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
    
    func callPutAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Any>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
      guard var url = URLComponents(string: "\(serverURL)") else {
        failure("Invalid URL")
        return
      }
        
      // Network request
        AF.request(url, method: .put, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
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
//        AF.requ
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
    
    
    
    func callMultipartFormDataAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, files: [String:Any]? = nil, success: @escaping ((AFDataResponse<Any>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
        
        guard var endUrl = URLComponents(string: "\(serverURL)") else {
            failure("Invalid URL")
            return
        }
        
//        multipartFormData.append(image!.jpegData(compressionQuality: 0.5)!, withName: "upload_data" , fileName: "file.jpeg", mimeType: "image/jpeg")
        
        
        AF.upload(multipartFormData: { multipartFormData in
                
            for (key, value) in (parameters ?? [:]) {
                    if let temp = value as? String {
                        multipartFormData.append(temp.data(using: .utf8)!, withName: key)
                    }
                    if let temp = value as? Int {
                        multipartFormData.append("\(temp)".data(using: .utf8)!, withName: key)
                    }
                    if let temp = value as? NSArray {
                        temp.forEach({ element in
                            let keyObj = key + "[]"
                            if let string = element as? String {
                                multipartFormData.append(string.data(using: .utf8)!, withName: keyObj)
                            } else
                                if let num = element as? Int {
                                    let value = "\(num)"
                                    multipartFormData.append(value.data(using: .utf8)!, withName: keyObj)
                            }
                        })
                    }
                }
            if let files = files {
                for (key, value) in files {
                 
                    if let image = value as? UIImage {
                        if let imageData = image.jpegData(compressionQuality: 0.5) {
                            multipartFormData.append(imageData, withName: "file", fileName: "\(Date.init().timeIntervalSince1970).png", mimeType: "image/png")
                        }
                    }
                    
                }
            }
            }, to: endUrl, method: .post , headers: headers)
                .responseJSON(completionHandler: { (response) in
                    
                    print(response)
                    
                    if let err = response.error{
                        print(err)
//                        onError?(err)
                        failure(err.localizedDescription)
                        return
                    }
                    print("Succesfully uploaded")
                    
                    let json = response.self
               
                    if (json != nil)
                    {
//                        let jsonObject = JSON(json!)
//                        print(jsonObject)
                    }
                })
          
    }
    
  

}
