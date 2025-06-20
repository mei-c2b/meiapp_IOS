//
//  APIManager.swift
//  MEI
//
//  Created by Visions  IOS on 19/09/24.
//

import Alamofire
import Foundation
public typealias FailureMessage = String

public class APIManager {
  public static let shared = APIManager()
    
    enum ApiErrors: String {
        case invalidToken = "Invalid token"
        case notAuthenticated = "Not authenticated"
    }
    // Store references to ongoing requests that you can cancel later
        private var ongoingRequests: [String: Request] = [:]
    
    
//    func formDataApiHit() {
//        
//        AF.upload.
//        (multipartFormData: { 
//            
//        }, with: <#T##any URLRequestConvertible#>
//        
//        Alamofire.upload(
//              .POST,
//              URLString: fullUrl, // http://httpbin.org/post
//              multipartFormData: { multipartFormData in
//                  multipartFormData.appendBodyPart(fileURL: imagePathUrl!, name: "photo")
//                  multipartFormData.appendBodyPart(fileURL: videoPathUrl!, name: "video")
//                  multipartFormData.appendBodyPart(data: Constants.AuthKey.dataUsingEncoding(NSUTF8StringEncoding, allowLossyConversion: false)!, name :"authKey")
//                  multipartFormData.appendBodyPart(data: "\(16)".dataUsingEncoding(NSUTF8StringEncoding, allowLossyConversion: false)!, name :"idUserChallenge")
//                  multipartFormData.appendBodyPart(data: "comment".dataUsingEncoding(NSUTF8StringEncoding, allowLossyConversion: false)!, name :"comment")
//                  multipartFormData.appendBodyPart(data:"\(0.00)".dataUsingEncoding(NSUTF8StringEncoding, allowLossyConversion: false)!, name :"latitude")
//                  multipartFormData.appendBodyPart(data:"\(0.00)".dataUsingEncoding(NSUTF8StringEncoding, allowLossyConversion: false)!, name :"longitude")
//                  multipartFormData.appendBodyPart(data:"India".dataUsingEncoding(NSUTF8StringEncoding, allowLossyConversion: false)!, name :"location")
//              },
//              encodingCompletion: { encodingResult in
//                  switch encodingResult {
//                  case .Success(let upload, _, _):
//                      upload.responseJSON { request, response, JSON, error in
//
//
//                      }
//                  case .Failure(let encodingError):
//
//                  }
//              }
//          )
//
//    }
    
    func callRawParametersPutAPI(serverURL: String, headers: HTTPHeaders? = nil, rowparameters: Parameters? = nil, requestId: String? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
        guard URLComponents(string: "\(serverURL)") != nil else {
        failure("Invalid URL")
        return
      }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
         
        print("url is: \(serverURL)")
        print("headers: \(headers)")
        print("rowparameters are: \(rowparameters ?? [:])")
        
        var JsonString = "" //  Ex.:-  "{\"action\": \"fetch-data\"}"
        
        if let rowparams = rowparameters {
            do {
                // Convert the dictionary to Data using JSONSerialization
                let jsonData = try JSONSerialization.data(withJSONObject: rowparams, options: .prettyPrinted)
                
                // Convert the Data to a JSON String
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    print(jsonString)
                    JsonString = jsonString
                }
            } catch {
                print("Error converting dictionary to JSON: \(error)")
            }
        }

             
               var request = URLRequest(url: URL(string: serverURL)!)
               request.httpMethod = HTTPMethod.put.rawValue
               request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
             
//        if headers != nil {
//            if let headerValues = (headers as! HTTPHeaders).dictionary as? [String: String] {
                // Loop through the dictionary and add each header to the request
        for (key, value) in headers.dictionary {
//                    for (key, value) in headerValues {
                    request.setValue(value, forHTTPHeaderField: key)
                }
//            }
//        }
        
        if JsonString.isEmpty == false {
            let pjson = JsonString
            let data = (pjson.data(using: .utf8))! as Data
            
            request.httpBody = data
        }
        
//        let request = AF.request(url, method: .post, parameters: parameters != nil ? parameters! : [:], encoding: JSONEncoding.default, headers: headers)
//                ongoingRequests[requestId ?? UUID().uuidString] = request  // Store the request
//        request.httpBody
        
        AF.request(request).responseData { response in
//        AF.request(request).responseJSON { (response) in
                
//          request.responseJSON { response in
                    print("callPostAPI is \(response)")
              if response.response?.statusCode == 401 {
                  self.openLoginView()
                  var failureMsg = "Token has been expired"
                  if let data = response.data {
                      if let msg = String(data: data, encoding: .utf8) {
                          failureMsg = msg
                      }
                  }
                  failure(failureMsg)
              } else {
                  switch response.result {
                  case .success:
                      success(response)
                  case let .failure(error):
                      failure(error.localizedDescription)
                  }
              }
        }
        
    }
    func callRawParametersPostAPI(serverURL: String, headers: HTTPHeaders? = nil, rowparameters: Parameters? = nil, requestId: String? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
        guard URLComponents(string: "\(serverURL)") != nil else {
        failure("Invalid URL")
        return
      }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
         
        print("url is: \(serverURL)")
        print("headers: \(headers)")
        print("rowparameters are: \(rowparameters ?? [:])")
        
        var JsonString = "" //  Ex.:-  "{\"action\": \"fetch-data\"}"
        
        if let rowparams = rowparameters {
            do {
                // Convert the dictionary to Data using JSONSerialization
                let jsonData = try JSONSerialization.data(withJSONObject: rowparams, options: .prettyPrinted)
                
                // Convert the Data to a JSON String
                if let jsonString = String(data: jsonData, encoding: .utf8) {
                    print(jsonString)
                    JsonString = jsonString
                }
            } catch {
                print("Error converting dictionary to JSON: \(error)")
            }
        }

             
               var request = URLRequest(url: URL(string: serverURL)!)
               request.httpMethod = HTTPMethod.post.rawValue
               request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        
        if JsonString.isEmpty == false {
            let pjson = JsonString
            let data = (pjson.data(using: .utf8))! as Data
            
            request.httpBody = data
        }
        
//        let request = AF.request(url, method: .post, parameters: parameters != nil ? parameters! : [:], encoding: JSONEncoding.default, headers: headers)
//                ongoingRequests[requestId ?? UUID().uuidString] = request  // Store the request
//        request.httpBody
        AF.request(request).responseData { (response) in
//        AF.request(request).responseJSON { (response) in
                
//          request.responseJSON { response in
                    print("callPostAPI is \(response)")
              if response.response?.statusCode == 401 {
                  self.openLoginView()
                  var failureMsg = "Token has been expired"
                  if let data = response.data {
                      if let msg = String(data: data, encoding: .utf8) {
                          failureMsg = msg
                      }
                  }
                  failure(failureMsg)
              } else {
                  switch response.result {
                  case .success:
                      success(response)
                  case let .failure(error):
                      failure(error.localizedDescription)
                  }
              }
        }
        
    }
  
  func callPostAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, requestId: String? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
    
      guard let url = URLComponents(string: "\(serverURL)") else {
      failure("Invalid URL")
      return
    }
      
      //Set the Cookie header in Alamofire request
      let headers: HTTPHeaders = cookie(headers)
       
      print("url is: \(serverURL)")
      print("headers: \(headers)")
      print("parameters are: \(parameters ?? [:])")
    // Network request
//      AF.request(url, method: .post, parameters: parameters != nil ? parameters! : [:], encoding: JSONEncoding.default, headers: headers)
//      .responseJSON { response in
//          print("callPostAPI is \(response)")
      let request = AF.request(url, method: .post, parameters: parameters != nil ? parameters! : [:], encoding: JSONEncoding.default, headers: headers)
              ongoingRequests[requestId ?? UUID().uuidString] = request  // Store the request
      request.responseData { response in
//        request.responseJSON { response in
                  print("callPostAPI is \(response)")
            if response.response?.statusCode == 401 {
                self.openLoginView()
                var failureMsg = "Token has been expired"
                if let data = response.data {
                    if let msg = String(data: data, encoding: .utf8) {
                        failureMsg = msg
                    }
                }
                failure(failureMsg)
            } else {
                switch response.result {
                case .success:
                    success(response)
                case let .failure(error):
                    failure(error.localizedDescription)
                }
            }
      }
      
  }
    
    func callGetAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, requestId: String? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
        
      let escapedString = serverURL.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed )
        
        guard let url = URL(string: escapedString ?? "") else {
        failure("Invalid URL")
        return
      }
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
        
        print("URL: \(url)")
        print("header: \(headers)")
        print("Parameters: \(parameters ?? [:])")
        
      // Network request
//        AF.request(url, method: .get, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
//        .responseJSON { response in
//            print("Get Api response: \(response)")
        let request = AF.request(url, method: .get, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
               ongoingRequests[requestId ?? UUID().uuidString] = request
        request.responseData { response in
//               request.responseJSON { response in
                   print("Get Api response: \(response)")
//            guard let data = response.data else {
//            let responseUTF  = String(data: response.data!, encoding: .utf8)!
//            print(responseUTF)
            
//            if responseUTF == ApiErrors.invalidToken.rawValue {
//                failure(responseUTF)
//            } else {
                   if response.response?.statusCode == 401 {
                       self.openLoginView()
                       var failureMsg = "Token has been expired"
                       if let data = response.data {
                           if let msg = String(data: data, encoding: .utf8) {
                               failureMsg = msg
                           }
                       }
                       failure(failureMsg)
                   } else {
                       switch response.result {
                       case .success:
                           success(response)
                       case let .failure(error):
                           failure(error.localizedDescription)
                       }
                   }
//            }
        }
    }
    
    func callPutURLEncodingAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
        guard let url = URLComponents(string: "\(serverURL)") else {
        failure("Invalid URL")
        return
      }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
        
        print("URL: \(url)")
        print("header: \(headers)")
        print("Parameters: \(parameters ?? [:])")
        
      // Network request
        AF.request(url, method: .put, parameters: parameters, encoding: URLEncoding.default, headers: headers)
            .responseData { response in
//        .responseJSON { response in
            print("Put Api response: \(response)")
            if response.response?.statusCode == 401 {
                self.openLoginView()
                var failureMsg = "Token has been expired"
                if let data = response.data {
                    if let msg = String(data: data, encoding: .utf8) {
                        failureMsg = msg
                    }
                }
                failure(failureMsg)
            } else {
                switch response.result {
                case .success:
                    success(response)
                case let .failure(error):
                    failure(error.localizedDescription)
                }
            }
        }
    }
    
    func callPutAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
        guard let url = URLComponents(string: "\(serverURL)") else {
        failure("Invalid URL")
        return
      }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
        
        print("URL: \(url)")
        print("header: \(headers)")
        print("Parameters: \(parameters ?? [:])")
        
      // Network request
        AF.request(url, method: .put, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
            .responseData { response in
//        .responseJSON { response in
            print("Put Api response: \(response)")
            if response.response?.statusCode == 401 {
                self.openLoginView()
                var failureMsg = "Token has been expired"
                if let data = response.data {
                    if let msg = String(data: data, encoding: .utf8) {
                        failureMsg = msg
                    }
                }
                failure(failureMsg)
            } else {
                switch response.result {
                case .success:
                    success(response)
                case let .failure(error):
                    failure(error.localizedDescription)
                }
            }
        }
    }
    
//    func callPutAPIDavidNew(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Any>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
//      
//      guard var url = URLComponents(string: "\(serverURL)") else {
//        failure("Invalid URL")
//        return
//      }
//        
//        //Set the Cookie header in Alamofire request
//        let headers: HTTPHeaders = cookie(headers)
//        
//        print("URL: \(url)")
//        print("header: \(headers)")
//        print("Parameters: \(parameters ?? [:])")
//        
//        let mutableDictionary = NSMutableDictionary()
//      // Network request
//        AF.request(url, method: .put, parameters: mutableDictionary as! Parameters, encoding: JSONEncoding.default, headers: headers)
//        .responseJSON { response in
//            print("Put Api response: \(response)")
//            if response.response?.statusCode == 401 {
//                self.openLoginView()
//                var failureMsg = "Token has been expired"
//                if let data = response.data {
//                    if let msg = String(data: data, encoding: .utf8) {
//                        failureMsg = msg
//                    }
//                }
//                failure(failureMsg)
//            } else {
//                switch response.result {
//                case .success:
//                    success(response)
//                case let .failure(error):
//                    failure(error.localizedDescription)
//                }
//            }
//        }
//    }
    

    
    
    
    func callDeleteAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
        guard let url = URLComponents(string: "\(serverURL)") else {
        failure("Invalid URL")
        return
      }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
        
      // Network request
        AF.request(url, method: .delete, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
            .responseData { response in
//        .responseJSON { response in
            print("Delete api response: \(response)")
          switch response.result {
          case .success:
            success(response)
          case let .failure(error):
            failure(error.localizedDescription)
          }
        }
    }
    
    func callAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
      
        guard let url = URLComponents(string: "\(serverURL)") else {
        failure("Invalid URL")
        return
      }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
        
      // Network request
//        AF.requ
        AF.request(url, method: .get, parameters: parameters, encoding: JSONEncoding.default, headers: headers)
            .responseData { response in
//        .responseJSON { response in
            if response.response?.statusCode == 401 {
                self.openLoginView()
                var failureMsg = "Token has been expired"
                if let data = response.data {
                    if let msg = String(data: data, encoding: .utf8) {
                        failureMsg = msg
                    }
                }
                failure(failureMsg)
            } else {
                switch response.result {
                case .success:
                    success(response)
                case let .failure(error):
                    failure(error.localizedDescription)
                }
            }
        }
    }
    
    
    func callMultipartFormDataPostAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, files: [String:Any]? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
        
        guard let endUrl = URLComponents(string: "\(serverURL)") else {
            failure("Invalid URL")
            return
        }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
        
        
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
                            if key == "profile_img" {
                                multipartFormData.append(imageData, withName: "profile_img", fileName: "\(Date.init().timeIntervalSince1970).png", mimeType: "image/png")
//                            } else if key == "chat_file" {
//                                multipartFormData.append(imageData, withName: "chat_file", fileName: "\(Date.init().timeIntervalSince1970).png", mimeType: "image/png")
                            } else {
                                multipartFormData.append(imageData, withName: key, fileName: "\(Date.init().timeIntervalSince1970).png", mimeType: "image/png")
                            }
                        }
                    } else if let fileURL = value as? URL {
                        do {
                        let fileData: Data = try Data(contentsOf: fileURL)
                        let ext = (fileURL.lastPathComponent).split(separator: ".").last ?? ""
                        multipartFormData.append(fileData, withName: key, fileName: "\(Date.init().timeIntervalSince1970).\(ext)", mimeType: "application/\(ext)")
                            fileURL.stopAccessingSecurityScopedResource()
                        } catch {
                            print("Error reading file: \(error.localizedDescription)")
                            fileURL.stopAccessingSecurityScopedResource()
                        }
                        
                    }
                    
                }
            }
            }, to: endUrl, method: .post , headers: headers)
        .responseData(completionHandler: { (response) in
//                .responseJSON(completionHandler: { (response) in
                    if let err = response.error{
                        print(err)
//                        onError?(err)
                        print("err is \(err.localizedDescription)")
                        failure(err.localizedDescription)
                        return
                    }
                    print("Succesfully uploaded")
                    print("response is multipart\(response)")
                    success(response)
                })
          
    }
    
    func callMultipartFormDataPutAPI(serverURL: String, headers: HTTPHeaders? = nil, parameters: Parameters? = nil, files: [String:Any]? = nil, success: @escaping ((AFDataResponse<Data>) -> Void), failure: @escaping ((FailureMessage) -> Void)) {
        
        guard let endUrl = URLComponents(string: "\(serverURL)") else {
            failure("Invalid URL")
            return
        }
        
        //Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = cookie(headers)
        
        print("url is: \(endUrl)")
        print("headers: \(headers)")
        print("parameters are: \(parameters ?? [:])")
        
//        multipartFormData.append(image!.jpegData(compressionQuality: 0.5)!, withName: "upload_data" , fileName: "file.jpeg", mimeType: "image/jpeg")
        
        
        AF.upload(multipartFormData: { multipartFormData in
            /*
            for (key, value) in params {
                               if let val = value as? Parameters {
                                   for (key1, value) in val {
                                       multipartFormData.append("\(value)".data(using: String.Encoding.utf8)!, withName: "\(key)[\(key1)]" as String)
                                   }
                                   multipartFormData.append(UIImageJPEGRepresentation(image, 0.5)!, withName: "\(key)[logo]", fileName: "company-logo.jpeg", mimeType: "image/jpeg")
                               } else {
                                   multipartFormData.append("\(value)".data(using: String.Encoding.utf8)!, withName: key as String)
                               }
                           }
            */
                
            for (key, value) in (parameters ?? [:]) {
                    if let temp = value as? String {
                        multipartFormData.append(temp.data(using: .utf8)!, withName: key)
                    }
                    if let temp = value as? Int {
                        multipartFormData.append("\(temp)".data(using: .utf8)!, withName: key)
                    }
                
                if let temp = value as? Bool {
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
                    if let tempval = value as? Parameters {
                        for (key1, value) in tempval {
                            multipartFormData.append("\(value)".data(using: String.Encoding.utf8)!, withName: "\(key)[\(key1)]" as String)
                        }
                    }
                }
            if let files = files {
                for (key, value) in files {
                 
                    if let image = value as? UIImage {
                        if let imageData = image.jpegData(compressionQuality: 0.5) {
                            if key == "profile_img" {
                                multipartFormData.append(imageData, withName: "profile_img", fileName: "\(Date.init().timeIntervalSince1970).png", mimeType: "image/png")
                            } else {
                                multipartFormData.append(imageData, withName: "\(key)", fileName: "\(Date.init().timeIntervalSince1970).png", mimeType: "image/png")
                            }
                        }
                    }
                    
                }
            }
            }, to: endUrl, method: .put , headers: headers)
        .responseData(completionHandler: { (response) in
//                .responseJSON(completionHandler: { (response) in
                    if let err = response.error{
                        print(err)
//                        onError?(err)
                        print("err is \(err.localizedDescription)")
                        failure(err.localizedDescription)
                        return
                    }
                    print("Succesfully uploaded")
                    print("response is multipart\(response)")
                    success(response)
                })
          
    }
    
    // Method to cancel all requests
     func cancelAllRequests() {
         for (_, request) in ongoingRequests {
             request.cancel()
         }
         ongoingRequests.removeAll() // Clear all ongoing requests
     }
     
     // Method to cancel a specific request by its ID
     func cancelRequest(withRequestId requestId: String) {
         if let request = ongoingRequests[requestId] {
             request.cancel()
             ongoingRequests.removeValue(forKey: requestId)
             print("Request with ID \(requestId) has been cancelled.")
         } else {
             print("No request found with ID \(requestId) to cancel.")
         }
     }
    
    private func openLoginView() {
        NotificationCenter.default.post(name: Notification.Name.taskOpenLoginView, object: true)
    }

    private func cookie(_ header: HTTPHeaders? = nil) -> HTTPHeaders {
        
        var domain: String {
            switch ServerURL.constantKey {
            case .visionsdemo:
                return "meiapp-api.visionsdemo.com"
            case .local:
                return "192.168.25.47:8000"
            case .localSecond:
                return "192.168.25.44:8000"
            case .development:
                return "api-dev.meiapp.app"
            case .staging:
                return "api-stg.meiapp.app"
            case .production:
                return "api.meiapp.app"
            }
        }
        
        var path: String {
            switch ServerURL.constantKey {
            case .visionsdemo:
                return "/api/"
            case .local:
                return "/api/"
            case .localSecond:
                return "/api/"
            case .development:
                return "/api/"
            case .staging:
                return "/api/"
            case .production:
                return "/api/"
            }
        }
        
        // Step 1: Create a cookie with the language code
        let languageCode = Prefs.shared.isSelectedAppLanguage.code // Or any other language code, like "fr-FR"
        let cookieProperties: [HTTPCookiePropertyKey: Any] = [
            .domain: domain,  // Change this to your domain
            .path: path,
            .name: "selected_language",    // Cookie name
            .value: languageCode,     // Cookie value (language code)
            .secure: "TRUE",          // Optional: set secure flag
            .expires: NSDate().addingTimeInterval(3600) // Cookie expires in 1 hour
        ]

        if let cookie = HTTPCookie(properties: cookieProperties) {
            // Save the cookie in HTTPCookieStorage
            HTTPCookieStorage.shared.setCookie(cookie)
        }

        // Step 2: Prepare the Cookie header with the created cookie
        let cookieHeader = HTTPCookieStorage.shared.cookies?.compactMap { cookie -> String in
            return "\(cookie.name)=\(cookie.value)"
        }.joined(separator: "; ") ?? ""

        // Step 3: Set the Cookie header in Alamofire request
        let headers: HTTPHeaders = [
            "Cookie": cookieHeader
        ]
        
        if var allHeaders = header {
            allHeaders.add(name: "Cookie", value: cookieHeader)
            return allHeaders
        } else {
            return headers
        }
        
    }
}
