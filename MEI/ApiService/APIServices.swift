//
//  APIServices.swift
//  MEI
//
//  Created by Visions  IOS on 19/09/24.
//

import Alamofire

struct APIServices {
    public static let shared = APIServices()
    
    //Login
    func callCreateLogin(parameters: Parameters? = nil, success: @escaping (_ result: CreateLoginResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        print("Parameters---- \(parameters)")
        print("API Name---- \(ServerURL.login)")

        APIManager.shared.callPostAPI(serverURL: ServerURL.login, headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createLoginResponse = try JSONDecoder().decode(CreateLoginResponse.self, from: data)
                    success(createLoginResponse)
                }
            } catch {
                failure(FailureMessage(error.localizedDescription))
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    //Signup
    func callCreateSignup(parameters: Parameters? = nil, success: @escaping (_ result: CreateSignupResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        APIManager.shared.callPostAPI(serverURL: ServerURL.signup, headers: headers, parameters: parameters, success: { response in
            var message = "msg"
            do {
                if let data = response.data {
                    print("come in response data")
                    
                    do {
                        let json = try JSONSerialization.jsonObject(with: data,options: .mutableContainers)
                        print(json)
                    } catch let myJSONError {
                        print(myJSONError)
                        print("HB ERROR IS HERE ")
                    }
//                    let jsonData = try JSONSerialization.data(withJSONObject: data, options: [])
//                              
//                              // Convert JSON data to a string for printing or further use
//                              if let jsonString = String(data: jsonData, encoding: .utf8) {
//                                  print(jsonString)
//                              }
                    
                    let createSignupResponse = try JSONDecoder().decode(CreateSignupResponse.self, from: data)
                    
                    success(createSignupResponse)
                }
            } catch {
                failure(FailureMessage(error.localizedDescription))
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
  
    
    //Language Api
    func callLanguageApi(parameters: Parameters? = nil, success: @escaping (_ result: CreateLanguageResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        APIManager.shared.callGetAPI(serverURL: ServerURL.languages, headers: headers, parameters: parameters, success: { response in
            var message = "msg"
            do {
                if let data = response.data {
                    debugPrint("Language Api Response is \(response)")
//                    let jsonData = try JSONSerialization.data(withJSONObject: data, options: [])
//                    
//                    // Convert JSON data to a string for printing or further use
//                    if let jsonString = String(data: jsonData, encoding: .utf8) {
//                        print(jsonString)
//                    }
                    let createLanguageResponse = try JSONDecoder().decode(CreateLanguageResponse.self, from: data)
                    
                    success(createLanguageResponse)
                }
            } catch {
                failure(FailureMessage(error.localizedDescription))
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Change Language Api
    func callChangeLanguageApi(parameters: Parameters? = nil, success: @escaping (_ result: CreateChangeLanguageResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        APIManager.shared.callPostAPI(serverURL: ServerURL.languages, headers: headers, parameters: parameters, success: { response in
            var message = "msg"
            do {
                if let data = response.data {
                    debugPrint("CreateChangeLanguageResponse")
                    let createChangeLanguageResponse = try JSONDecoder().decode(CreateChangeLanguageResponse.self, from: data)
                    
                    success(createChangeLanguageResponse)
                }
            } catch {
                failure(FailureMessage(error.localizedDescription))
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    
    
}
