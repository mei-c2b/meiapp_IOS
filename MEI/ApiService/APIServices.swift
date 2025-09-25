//
//  APIServices.swift
//  MEI
//
//  Created by Visions  IOS on 19/09/24.
//

import Alamofire
import Foundation

struct APIServices {
    public static let shared = APIServices()
    
    //Login
    func callCreateLogin(parameters: Parameters? = nil, success: @escaping (_ result: CreateLoginResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        print("Parameters---- \(parameters ?? [:])")
        print("API Name---- \(ServerURL.login)")
//        APIManager.shared.callPostAPI(serverURL: ServerURL.login, headers: headers, parameters: parameters, success: { response in
        APIManager.shared.callMultipartFormDataPostAPI(serverURL: ServerURL.login, headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createLoginResponse = try JSONDecoder().decode(CreateLoginResponse.self, from: data)
                    usersPrefsData(firstName: createLoginResponse.data?.first_name, lastName: createLoginResponse.data?.last_name, profileImage: nil, email: nil, currencySymbol: createLoginResponse.data?.currency_symbol, documentSessionID: nil, addressCountry: createLoginResponse.data?.address_country)
                    success(createLoginResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Signup
    func callCreateSignup(parameters: Parameters? = nil, success: @escaping (_ result: CreateSignupResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        print("Parameters---- \(parameters ?? [:])")
        print("API Name---- \(ServerURL.signup)")
        
        APIManager.shared.callPostAPI(serverURL: ServerURL.signup, headers: headers, parameters: parameters, success: { response in
//            var message = "msg"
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
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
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
//            var message = "msg"
            do {
                if let data = response.data {
//                    debugPrint("Language Api Response is \(response)")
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
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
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
//            var message = "msg"
            do {
                if let data = response.data {
//                    debugPrint("CreateChangeLanguageResponse")
                    let createChangeLanguageResponse = try JSONDecoder().decode(CreateChangeLanguageResponse.self, from: data)
                    
                    success(createChangeLanguageResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    
    //Forgot Password Api
    func callCreateForgotPassword(parameters: Parameters? = nil, success: @escaping (_ result: CreateForgotPasswordResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        print("Parameters---- \(parameters ?? [:])")
        print("API Name---- \(ServerURL.forgotPassword)")

        APIManager.shared.callPostAPI(serverURL: ServerURL.forgotPassword, headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createForgotPasswordResponse = try JSONDecoder().decode(CreateForgotPasswordResponse.self, from: data)
                    success(createForgotPasswordResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Logout
    func callCreateLogout(parameters: Parameters? = nil, success: @escaping (_ result: CreateLogoutResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        print("Parameters---- \(parameters ?? [:])")
        print("API Name---- \(ServerURL.login)")

        APIManager.shared.callPostAPI(serverURL: ServerURL.logout, headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createLogoutResponse = try JSONDecoder().decode(CreateLogoutResponse.self, from: data)
                    success(createLogoutResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // update user
    func callUpdateUser(parameters: Parameters? = nil, success: @escaping (_ result: CreateUpdateUserResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken

        APIManager.shared.callPutAPI(serverURL: ServerURL.updateUser, headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createUpdateUserResponse = try JSONDecoder().decode(CreateUpdateUserResponse.self, from: data)
                    usersPrefsData(firstName: createUpdateUserResponse.data?.first_name, lastName: createUpdateUserResponse.data?.last_name, profileImage: createUpdateUserResponse.data?.profile_img, email: nil, currencySymbol: createUpdateUserResponse.data?.currency?.symbol, documentSessionID: nil, addressCountry: createUpdateUserResponse.data?.address_country)
                    success(createUpdateUserResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }

    // profile
    func callProfile(parameters: Parameters? = nil, success: @escaping (_ result: CreateProfileResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken

        APIManager.shared.callGetAPI(serverURL: ServerURL.profile, headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createProfileResponse = try JSONDecoder().decode(CreateProfileResponse.self, from: data)
                    
                    usersPrefsData(firstName: createProfileResponse.data?.first_name, lastName: createProfileResponse.data?.last_name, profileImage: createProfileResponse.data?.profile_img, email: nil, currencySymbol: createProfileResponse.data?.currency?.symbol, documentSessionID: nil, addressCountry: createProfileResponse.data?.address_country)
                    
                    success(createProfileResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // update user with Profile
    func callUpdateUserWithProfile(parameters: Parameters? = nil, profileImage: UIImage?, success: @escaping (_ result: CreateUpdateUserResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken

        APIManager.shared.callMultipartFormDataPutAPI(serverURL: ServerURL.updateUser, headers: headers, parameters: parameters, files: profileImage != nil ? ["profile_img": profileImage!] : [:], success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createUpdateUserResponse = try JSONDecoder().decode(CreateUpdateUserResponse.self, from: data)
                    usersPrefsData(firstName: createUpdateUserResponse.data?.first_name, lastName: createUpdateUserResponse.data?.last_name, profileImage: createUpdateUserResponse.data?.profile_img, email: nil, currencySymbol: createUpdateUserResponse.data?.currency?.symbol, documentSessionID: nil, addressCountry: createUpdateUserResponse.data?.address_country)
                    success(createUpdateUserResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Countries Api
    func callCountriesApi(parameters: Parameters? = nil, success: @escaping (_ result: CreateCountriesResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.countries, headers: headers, parameters: parameters, success: { response in
            do {
                if let data = response.data {
                    let createCountriesResponse = try JSONDecoder().decode(CreateCountriesResponse.self, from: data)
                    success(createCountriesResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
//    //Organizations Api before use this function for get organnization
//    func callOrganizationsApi(country_id: Int, parameters: Parameters? = nil, success: @escaping (_ result: CreateOrganizationsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
//        var headers = HTTPHeaders()
//        headers["Content-Type"] = "application/json"
//        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
//        APIManager.shared.callGetAPI(serverURL: ServerURL.organizations + "?country_id=\(country_id)", headers: headers, parameters: parameters, success: { response in
//            do {
//                if let data = response.data {
//                    let createOrganizationsResponse = try JSONDecoder().decode(CreateOrganizationsResponse.self, from: data)
//                    success(createOrganizationsResponse)
//                }
//            } catch {
//                failure(FailureMessage(error.localizedDescription))
//    failure(LocalizedText.something_went_wrong.localized())
//            }
//        }, failure: { error in
//            failure(FailureMessage(error))
//        })
//    }
    
    //Organizations Api
    func callOrganizationsApi(country_name: String, parameters: Parameters? = nil, success: @escaping (_ result: CreateOrganizationsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.organizations + "?country_name=\(country_name)", headers: headers, parameters: parameters, success: { response in
            do {
                if let data = response.data {
                    let createOrganizationsResponse = try JSONDecoder().decode(CreateOrganizationsResponse.self, from: data)
                    success(createOrganizationsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //DocumentTypes Api
    func callDocumentTypesApi(parameters: Parameters? = nil, success: @escaping (_ result: CreateDocumentTypeResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.documentTypes, headers: headers, parameters: parameters, success: { response in
            do {
                if let data = response.data {
                    let createDocumentTypeResponse = try JSONDecoder().decode(CreateDocumentTypeResponse.self, from: data)
                    success(createDocumentTypeResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //PersonalizeInfo Api
    func callPersonalizeInfoApi(files : [String: Any]? = nil, parameters: Parameters? = nil, success: @escaping (_ result: CreatePersonalizeInfoResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callMultipartFormDataPutAPI(serverURL: ServerURL.personalizeInfo, headers: headers, parameters: parameters, files: files, success: { response in
            do {
                if let data = response.data {
                    let createPersonalizeInfoResponse = try JSONDecoder().decode(CreatePersonalizeInfoResponse.self, from: data)
                    success(createPersonalizeInfoResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //PersonalizeUserInfo Api
    func callPersonalizeUserInfoApi(parameters: Parameters? = nil, success: @escaping (_ result: CreatePersonalizeInfoResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.personalizeUserInfo, headers: headers, parameters: parameters, success: { response in
            do {
                if let data = response.data {
                    let createPersonalizeInfoResponse = try JSONDecoder().decode(CreatePersonalizeInfoResponse.self, from: data)
                    success(createPersonalizeInfoResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Category Api
    func getCategoryApi(parameters: Parameters? = nil, requestId: String, success: @escaping (_ result: CreateCategoryResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.categories, headers: headers, parameters: parameters, requestId: requestId, success: { response in
            do {
                if let data = response.data {
                    let createCategoryResponse = try JSONDecoder().decode(CreateCategoryResponse.self, from: data)
                    appLocalData(faq: createCategoryResponse.data?.faq, terms: createCategoryResponse.data?.terms_and_conditions, policy: createCategoryResponse.data?.privacy_policy)
                    success(createCategoryResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Items Api : portfolio service list
    func getItemsApi(limit: Int, page: Int, success: @escaping (_ result: CreateItemsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.items+"?limit=\(limit)&page=\(page)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createItemsResponse = try JSONDecoder().decode(CreateItemsResponse.self, from: data)
                    success(createItemsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    func getItemsApi(request: CreatePortfolioItemsRequest, success: @escaping (_ result: CreateItemsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.items+"?supplier_id=\(request.supplier_id)&limit=\(request.limit)&page=\(request.page)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createItemsResponse = try JSONDecoder().decode(CreateItemsResponse.self, from: data)
                    success(createItemsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Items Api : portfolio service by id
    func getItemsApi(itemID: Int, success: @escaping (_ result: CreateItemIDResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.items + "/\(itemID)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createItemIDResponse = try JSONDecoder().decode(CreateItemIDResponse.self, from: data)
                    success(createItemIDResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Items Api : portfolio add service
//    func postItemsApi(parameters: Parameters? = nil, success: @escaping (_ result: CreateAddItemsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
//        var headers = HTTPHeaders()
//        headers["Content-Type"] = "application/json"
//        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
//        print("headers: ",headers)
//        print("params: ",parameters ?? [:])
//        print("api url: ",ServerURL.items + "?item_id=0")
//        APIManager.shared.callPostAPI(serverURL: ServerURL.items + "?item_id=0", headers: headers, parameters: parameters, success: { response in
//            do {
//                if let data = response.data {
//                    let createAddItemsResponse = try JSONDecoder().decode(CreateAddItemsResponse.self, from: data)
//                    success(createAddItemsResponse)
//                }
//            } catch {
//                failure(FailureMessage(error.localizedDescription))
//    failure(LocalizedText.something_went_wrong.localized())
//            }
//        }, failure: { error in
//            failure(FailureMessage(error))
//        })
//    }
    
    //Items Api : portfolio add service
//    func postUpdateItemsApi(itemID: Int,parameters: Parameters? = nil, success: @escaping (_ result: CreateUpdateItemsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
//        var headers = HTTPHeaders()
//        headers["Content-Type"] = "application/json"
//        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
//        print("headers: ",headers)
//        print("params: ",parameters ?? [:])
//        print("api url: ",ServerURL.items + "?item_id=\(itemID)")
//        APIManager.shared.callPostAPI(serverURL: ServerURL.items + "?item_id=\(itemID)", headers: headers, parameters: parameters, success: { response in
//            do {
//                if let data = response.data {
//                    let createUpdateItemsResponse = try JSONDecoder().decode(CreateUpdateItemsResponse.self, from: data)
//                    success(createUpdateItemsResponse)
//                }
//            } catch {
//                failure(FailureMessage(error.localizedDescription))
//    failure(LocalizedText.something_went_wrong.localized())
//            }
//        }, failure: { error in
//            failure(FailureMessage(error))
//        })
//    }
    
    //Items Api : portfolio add service
    func postUpdateItemsApi(itemID: Int, itemImage: UIImage?, parameters: Parameters? = nil, success: @escaping (_ result: CreateUpdateItemsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        print("headers: ",headers)
        print("params: ",parameters ?? [:])
        print("api url: ",ServerURL.items + "?item_id=\(itemID)")
        APIManager.shared.callMultipartFormDataPostAPI(serverURL: ServerURL.items + "?item_id=\(itemID)", headers: headers, parameters: parameters, files: (itemImage != nil ? ["item_image":itemImage!] : nil), success: { response in
            do {
                if let data = response.data {
                    let createUpdateItemsResponse = try JSONDecoder().decode(CreateUpdateItemsResponse.self, from: data)
                    success(createUpdateItemsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Items Api : portfolio delete service
    func deleteItemsApi(itemID: Int, success: @escaping (_ result: CreateDeleteItemsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        print("api url: \(ServerURL.items + "/\(itemID)")")
        print("headers: ",headers)
        APIManager.shared.callDeleteAPI(serverURL: ServerURL.items + "/\(itemID)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createDeleteItemsResponse = try JSONDecoder().decode(CreateDeleteItemsResponse.self, from: data)
                    success(createDeleteItemsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    func getScheduleApi(parameters: Parameters? = nil, success: @escaping (_ result: GetScheculesResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.schedules, headers: headers, parameters: parameters, success: { response in
          do {
            if let data = response.data {
              let createItemsResponse = try JSONDecoder().decode(GetScheculesResponse.self, from: data)
              success(createItemsResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    func callUserInfo(success: @escaping (_ result: CreateUserInfoResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.userInfo, headers: headers, parameters: nil, success: { response in
          do {
            if let data = response.data {
              let createUserInfoResponse = try JSONDecoder().decode(CreateUserInfoResponse.self, from: data)
                usersPrefsData(faq: createUserInfoResponse.data?.faq ?? "", sharelink: createUserInfoResponse.data?.share_link ?? "", privacylink: createUserInfoResponse.data?.privacy_policy ?? "", termslink: createUserInfoResponse.data?.terms_and_condition ?? "")
              success(createUserInfoResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    func callUserInfo(supplier_id: Int, success: @escaping (_ result: CreateUserInfoResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.userInfo+"?supplier_id=\(supplier_id)", headers: headers, parameters: nil, success: { response in
          do {
            if let data = response.data {
              let createUserInfoResponse = try JSONDecoder().decode(CreateUserInfoResponse.self, from: data)
                usersPrefsData(faq: createUserInfoResponse.data?.faq ?? "", sharelink: createUserInfoResponse.data?.share_link ?? "", privacylink: createUserInfoResponse.data?.privacy_policy ?? "", termslink: createUserInfoResponse.data?.terms_and_condition ?? "")
              success(createUserInfoResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
      func postScheduleApi(parameters: Parameters, success: @escaping (_ result: GetScheculesResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
          print("parameters:", parameters)
        APIManager.shared.callPostAPI(serverURL: ServerURL.schedules, headers: headers, parameters: parameters, success: { response in
          do {
            if let data = response.data {
              let createItemsResponse = try JSONDecoder().decode(GetScheculesResponse.self, from: data)
              success(createItemsResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    // update language
    func callUpdateLanguage(languageID: Int, success: @escaping (_ result: CreateUpdateLanguageResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken

        APIManager.shared.callPutAPI(serverURL: ServerURL.language+"/\(languageID)", headers: headers, parameters: nil, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createUpdateLanguageResponse = try JSONDecoder().decode(CreateUpdateLanguageResponse.self, from: data)
                    success(createUpdateLanguageResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // update pushnotification
    func callUpdateEmailOrPushNotification(push: Bool, email: Bool, success: @escaping (_ result: CreateUpdateLanguageResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken

        APIManager.shared.callRawParametersPutAPI(serverURL: ServerURL.notificationStatus, headers: headers, rowparameters: ["send_push_notification": push, "send_mail_notification": email], success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createUpdateLanguageResponse = try JSONDecoder().decode(CreateUpdateLanguageResponse.self, from: data)
                    success(createUpdateLanguageResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
//    // update pushnotification old
//    func callUpdatePushNotification(status: Bool, success: @escaping (_ result: CreateUpdateLanguageResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
//        var headers = HTTPHeaders()
//        headers["content-type"] = "application/json"
//        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
//
//        APIManager.shared.callPutAPI(serverURL: ServerURL.notificationStatus, headers: headers, parameters: ["send_push_notification": status], success: { response in
//            print("response---- \(response)")
//            do {
//                if let data = response.data {
//                    let createUpdateLanguageResponse = try JSONDecoder().decode(CreateUpdateLanguageResponse.self, from: data)
//                    success(createUpdateLanguageResponse)
//                }
//            } catch {
////                failure(FailureMessage(error.localizedDescription))
//                failure(LocalizedText.something_went_wrong.localized())
//            }
//        }, failure: { error in
//            failure(FailureMessage(error))
//        })
//    }
    
    // get review
    func callSupplierReview(supplier_id: Int, isSupplier: Bool, limit: Int, page:Int, success: @escaping (_ result: CreateSupplierReviewResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        let reviewType: String = isSupplier ? "supplier" : "customer"
        
        // old url ServerURL.supplierReviews
        APIManager.shared.callGetAPI(serverURL: ServerURL.reviews+"?review_type=\(reviewType)&limit=\(limit)&page=\(page)&supplier_id=\(supplier_id)", headers: headers, parameters: nil, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createSupplierReviewResponse = try JSONDecoder().decode(CreateSupplierReviewResponse.self, from: data)
                    success(createSupplierReviewResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Create Connected Account
    func callCreateConnectedAccount(parameters: Parameters, success: @escaping (_ result: CreateConnectedAccountResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        APIManager.shared.callPostAPI(serverURL: ServerURL.createConnectedAccount, headers: headers, parameters: parameters, success: { response in
            do {
                if let data = response.data {
                    //Customize the response because this api formate not match with all other api formate
                    
                    var customizeResponse = CreateConnectedAccountResponse()
                    
                    if let dict = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
//                        if let detail = dict["detail"] as? [[String: Any]] { // before use
//                            if let msg = detail as? String {
//                                customizeResponse.message = msg
//                                customizeResponse.status = false
//                                customizeResponse.statusCode = 429
//                            }
//                        } else if let accountID = dict["account_id"] as? String {
//                            customizeResponse.account_id = accountID
//                            customizeResponse.status = true
//                            customizeResponse.statusCode = 200
//                        }
                        
                        if let accountLink = dict["account_link"] as? String {
                            customizeResponse.account_link = accountLink
                            customizeResponse.status = true
                            customizeResponse.statusCode = 200
                        } else {
                            customizeResponse.account_link = ""
                            customizeResponse.status = false
                            customizeResponse.statusCode = 429
                        }
                    }
                    success(customizeResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Create Account Link
    func callCreateAccountLink(accountID: String, success: @escaping (_ result: CreateAccountLinkResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        APIManager.shared.callPostAPI(serverURL: ServerURL.createAccountLink+"?account_id=\(accountID)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    //Customize the response because this api formate not match with all other api formate
                    
                    var customizeResponse = CreateAccountLinkResponse()
                    
                    if let dict = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                        if let detail = dict["detail"] as? [[String: Any]] {
//                            if let msg = detail as? String {
//                                customizeResponse.message = msg
//                                customizeResponse.status = false
//                                customizeResponse.statusCode = 429
//                            }
                        } else if let accountLink = dict["account_link"] as? String {
                            customizeResponse.account_link = accountLink
                            customizeResponse.status = true
                            customizeResponse.statusCode = 200
                        }
                    }
                    success(customizeResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Stripe Webhook
    func callStripeWebhook(success: @escaping (_ result: CreateStripeWebhookResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        APIManager.shared.callPostAPI(serverURL: ServerURL.stripeWebhook, headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    //Customize the response because this api formate not match with all other api formate
                    
                    var customizeResponse = CreateStripeWebhookResponse()
                    
                    if let dict = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                        if let detail = dict["detail"] as? String {
                            customizeResponse.message = detail
                            customizeResponse.status = false
                            customizeResponse.statusCode = 401
                        } else if let detail = dict["detail"] as? [[String: Any]] {
//                            if let msg = detail as? String {
//                                customizeResponse.message = msg
//                                customizeResponse.status = false
//                                customizeResponse.statusCode = 429
//                            }
                        } else if dict["account_link"] is String {

                            customizeResponse.status = true
                            customizeResponse.statusCode = 200
                        }
                    }
                    success(customizeResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    
    //Supplier List
    func callSupplierListApi(request: CreateSupplierListRequest, requestId: String, success: @escaping (_ result: CreateSupplierListResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        
        let genderTag = request.genderTag != nil ? "\(request.genderTag!)" : ""
        
        var url: String = ServerURL.supplierList+"?limit=\(request.limit)&page=\(request.page)&category_ids=\(request.category_ids)&address_country=\(request.address_country)&range=\(request.range)&price_min=\(request.price_min)&price_max=\(request.price_max)&subcategory_ids=\(request.subcategory_ids)&gender=\(genderTag)"
        
//        if request.organization_ids.isEmpty == false {
            url += "&organization_ids=\(request.organization_ids)"
//        }
        
//        if request.country_ids.isEmpty == false {
            url += "&country_ids=\(request.country_ids)"
//        }
        
//        if request.price_min != 0 {
//            url += "&price_min=\(request.price_min)"
//        }
        
//        if request.price_max != 0 {
//            url += "&price_max=\(request.price_max)"
//        }
        
//        if request.sort_by.isEmpty == false {
            url += "&sort_by=\(request.sort_by)"
//        }
        
//        if request.sort_order.isEmpty == false {
            url += "&sort_order=\(request.sort_order)"
//        }
        
//        if request.lat != 0 {
            url += "&lat=\(request.lat)"
//        }
        
//        if request.long != 0 {
            url += "&long=\(request.long)"
//        }
        
//        if request.average_rating != 0 {
            url += "&average_rating=\(request.average_rating)"
//        }
        
//        if request.category_search_keyword.isEmpty == false {
            url += "&category_search_keyword=\(request.category_search_keyword)"
//        }
        
        APIManager.shared.callGetAPI(serverURL: url, headers: headers, parameters: nil, requestId: requestId, success: { response in
            do {
                if let data = response.data {
                    let createSupplierListResponse = try JSONDecoder().decode(CreateSupplierListResponse.self, from: data)
                    success(createSupplierListResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    // Supplier info
    func callSupplierInfo(supplierID: Int, requestId:String, success: @escaping (_ result: CreateSupplierInfoResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.userInfo+"?supplier_id=\(supplierID)", headers: headers, parameters: nil, requestId: requestId, success: { response in
          do {
            if let data = response.data {
              let createSupplierInfoResponse = try JSONDecoder().decode(CreateSupplierInfoResponse.self, from: data)
              success(createSupplierInfoResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    //Supplier Servces Api : Service list
    func callSupplierServicesApi(supplierID: Int, limit: Int, page: Int, requestId:String, success: @escaping (_ result: CreateSupplierItemsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.items+"?supplier_id=\(supplierID)&limit=\(limit)&page=\(page)", headers: headers, parameters: nil, requestId: requestId, success: { response in
            do {
                if let data = response.data {
                    let createSupplierItemsResponse = try JSONDecoder().decode(CreateSupplierItemsResponse.self, from: data)
                    success(createSupplierItemsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Create Bookings Api
    func callCreateBookingsApi(parameters: Parameters, success: @escaping (_ result: CreateBookingsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callPostAPI(serverURL: ServerURL.createBookings, headers: headers, parameters: parameters, success: { response in
//            var message = "msg"
            do {
                if let data = response.data {
//                    debugPrint("CreateChangeLanguageResponse")
                    let createBookingsResponse = try JSONDecoder().decode(CreateBookingsResponse.self, from: data)
                    
                    success(createBookingsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // get Bookings
    func getBookings(request: CreateBookingRequest, success: @escaping (_ result: CreateGetBookingsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        let bookingDate: String = request.booking_date != nil ? dateToString(request.booking_date!, formate: DateFormate.ddslashMMslashyy) : ""
        let orderDate: String = request.order_date != nil ? dateToString(request.order_date!, formate: DateFormate.ddslashMMslashyy) : ""
//        let orderNumber: String = (request.order_number ?? "").replacingOccurrences(of: "#", with: "%")
        APIManager.shared.callGetAPI(serverURL: ServerURL.getBookings+"?booking_type=\(request.booking_type)&limit=\(request.limit)&page=\(request.page)&sort_by=\(request.sort_by ?? "")&sort_order=\(request.sort_order ?? "")&order_number=\(request.order_number ?? "")&order_status=\(request.order_status ?? "")&search=\(request.search ?? "")&booking_date=\(bookingDate)&order_date=\(orderDate)", headers: headers, parameters: nil, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createGetBookingsResponse = try JSONDecoder().decode(CreateGetBookingsResponse.self, from: data)
                    success(createGetBookingsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // get Booking
    func getBooking(orderID:Int, success: @escaping (_ result: CreateBookingResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.getBooking+"/\(orderID)", headers: headers, parameters: nil, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createBookingResponse = try JSONDecoder().decode(CreateBookingResponse.self, from: data)
                    success(createBookingResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // Update Booking
    func callUpdateBooking(orderID: Int, parameters: Parameters, success: @escaping (_ result: CreateUpdateBookingResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        
        APIManager.shared.callPutAPI(serverURL: ServerURL.updateBooking+"/\(orderID)", headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createUpdateBookingResponse = try JSONDecoder().decode(CreateUpdateBookingResponse.self, from: data)
                    success(createUpdateBookingResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //create Review Api
    func callCreateReview(reviewType: Int, orderID:Int,parameters: Parameters, success: @escaping (_ result: CreateReviewResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callPostAPI(serverURL: ServerURL.createReview+"/\(orderID)?reviewer_type=\(reviewType)", headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createReviewResponse = try JSONDecoder().decode(CreateReviewResponse.self, from: data)
                    success(createReviewResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Organizations Api
    func callOrganizationsApi(country_name: String, success: @escaping (_ result: CreateOrganizationsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.organizations + "?country_name=\(country_name)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createOrganizationsResponse = try JSONDecoder().decode(CreateOrganizationsResponse.self, from: data)
                    success(createOrganizationsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Regoins Api
    func callRegoinsApi(success: @escaping (_ result: CreateRegoinsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.regions, headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createRegoinsResponse = try JSONDecoder().decode(CreateRegoinsResponse.self, from: data)
                    success(createRegoinsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Chats Api
    func callChatApi(searchKeyword:String, success: @escaping (_ result: CreateChatListResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.chats+"?search_term=\(searchKeyword)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createChatListResponse = try JSONDecoder().decode(CreateChatListResponse.self, from: data)
                    success(createChatListResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    //Chats Api
    func callChatApi(participantID: Int, success: @escaping (_ result: CreateChatsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.chats+"/\(participantID)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createChatsResponse = try JSONDecoder().decode(CreateChatsResponse.self, from: data)
                    success(createChatsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //GetDisputedBookings Api
    func callGetDisputedBookingsApi(limit: Int, success: @escaping (_ result: CreateDesputeListResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: "\(ServerURL.getDisputedBookings)?limit=\(limit)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createDesputeListResponse = try JSONDecoder().decode(CreateDesputeListResponse.self, from: data)
                    success(createDesputeListResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //SendMessage Api
    func callSendMessageApi(request: CreateSendMessageRequest, success: @escaping (_ result: CreateChatsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callPostAPI(serverURL: ServerURL.sendMessage+"/\(request.conversation_id)", headers: headers, parameters: ["body": request.body], success: { response in
            do {
                if let data = response.data {
                    let createChatsResponse = try JSONDecoder().decode(CreateChatsResponse.self, from: data)
                    success(createChatsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //ChatsBookingDispute Api
    func callChatsBookingDisputeApi(disputeID: Int, success: @escaping (_ result: CreateDisputeChatsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.chatsBookingDispute+"/\(disputeID)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createDisputeChatsResponse = try JSONDecoder().decode(CreateDisputeChatsResponse.self, from: data)
                    success(createDisputeChatsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Chat Upload file
    func callChatUploadFile(uploadFile: UIImage, success: @escaping (_ result: CreateChatUploadFileResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callMultipartFormDataPostAPI(serverURL: ServerURL.chatUploadFile, headers: headers, parameters: nil, files: ["chat_file":uploadFile], success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createChatUploadFileResponse = try JSONDecoder().decode(CreateChatUploadFileResponse.self, from: data)
                    success(createChatUploadFileResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //nationalities Api
    func callNationalitiesApi(parameters: Parameters? = nil, success: @escaping (_ result: CreateNationalitiesResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.nationalities, headers: headers, parameters: parameters, success: { response in
            do {
                if let data = response.data {
                    let createNationalitiesResponse = try JSONDecoder().decode(CreateNationalitiesResponse.self, from: data)
                    success(createNationalitiesResponse)
                }
                                                                                                                                                                                                                                                                                                                                                                                                                } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    func callDeleteAccountApi(success: @escaping (_ result: CreateDeleteAccountResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callPostAPI(serverURL: ServerURL.deleteAccount, headers: headers, parameters: nil, success: { response in
          do {
            if let data = response.data {
              let createItemsResponse = try JSONDecoder().decode(CreateDeleteAccountResponse.self, from: data)
              success(createItemsResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    //BankAccountDetails Api
    func callBankAccountDetailsApi(success: @escaping (_ result: CreateBankAccountDetailsResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.bankAccountDetails, headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createBankAccountDetailsResponse = try JSONDecoder().decode(CreateBankAccountDetailsResponse.self, from: data)
                    success(createBankAccountDetailsResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //SupplierSubscription Api
    func callSupplierSubscriptionApi(request: CreateSupplierSubscriptionRequest, success: @escaping (_ result: CreateSupplierSubscriptionResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        let params = ["acknowledged":request.acknowledged, "autoRenewing":request.autoRenewing,"orderId":request.orderId,"productId":request.productId,"purchaseState":request.purchaseState,"purchaseTime":request.purchaseTime,"purchaseToken":request.purchaseToken,"quantity":request.quantity,"receipt_data":request.receiptDatabase64EncodedString] as [String : Any]
        APIManager.shared.callPostAPI(serverURL: ServerURL.supplierSubscription, headers: headers, parameters: params, success: { response in
            do {
                if let data = response.data {
                    let createSupplierSubscriptionResponse = try JSONDecoder().decode(CreateSupplierSubscriptionResponse.self, from: data)
                    success(createSupplierSubscriptionResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // UserDocumentApprovalStatus
    func callUserDocumentApprovalStatus(requestId: String, success: @escaping (_ result: CreateUserDocumentApprovalStatusResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.userDocumentApprovalStatus, headers: headers, parameters: nil, requestId: requestId, success: { response in
          do {
            if let data = response.data {
              let createUserDocumentApprovalStatusResponse = try JSONDecoder().decode(CreateUserDocumentApprovalStatusResponse.self, from: data)
              success(createUserDocumentApprovalStatusResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    
    func getBookingDisputeTypes(requestId: String, success: @escaping (_ result: CreateBookingDisputeTyeResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.bookingDisputeTypes, headers: headers, parameters: nil, requestId: requestId, success: { response in
          do {
            if let data = response.data {
              let createBookingDisputeTyeResponse = try JSONDecoder().decode(CreateBookingDisputeTyeResponse.self, from: data)
              success(createBookingDisputeTyeResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
            failure(FailureMessage(error))
        })
      }
    
    func postRaiseDispute(requestId: String, bookingID: Int, reasonID:Int, success: @escaping (_ result: CreateRaiseDisputeResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callPostAPI(serverURL: ServerURL.raiseDispute + "/\(bookingID)", headers: headers, parameters: ["dispute_type_id": reasonID], requestId: requestId, success: { response in
          do {
            if let data = response.data {
              let createRaiseDisputeResponse = try JSONDecoder().decode(CreateRaiseDisputeResponse.self, from: data)
              success(createRaiseDisputeResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
            failure(FailureMessage(error))
        })
      }
   
    //Chat Upload file
    func callChatUploadDocFile(uploadFile: URL, success: @escaping (_ result: CreateChatUploadFileResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callMultipartFormDataPostAPI(serverURL: ServerURL.chatUploadFile, headers: headers, parameters: nil, files: ["chat_file":uploadFile], success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createChatUploadFileResponse = try JSONDecoder().decode(CreateChatUploadFileResponse.self, from: data)
                    success(createChatUploadFileResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    func getMeasurementUnitsApi(parameters: Parameters? = nil, success: @escaping (_ result: CreateMeasurementUnitResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.measurementUnits, headers: headers, parameters: parameters, success: { response in
          do {
            if let data = response.data {
              let createMeasurementUnitResponse = try JSONDecoder().decode(CreateMeasurementUnitResponse.self, from: data)
              success(createMeasurementUnitResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    func getUpdateSupplierStripe(success: @escaping (_ result: CreateUpdateSupplierStripeResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callPutAPI(serverURL: ServerURL.updateSupplierStripe, headers: headers, parameters: nil, success: { response in
          do {
            if let data = response.data {
              let createUpdateSupplierStripeResponse = try JSONDecoder().decode(CreateUpdateSupplierStripeResponse.self, from: data)
              success(createUpdateSupplierStripeResponse)
            }
          } catch {
//            failure(FailureMessage(error.localizedDescription))
              failure(LocalizedText.something_went_wrong.localized())
          }
        }, failure: { error in
          failure(FailureMessage(error))
        })
      }
    
    // veriff sessionUrl
    func postGenerateVeriffSession(success: @escaping (_ result: CreateVeriffSessionResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
//        var headers = HTTPHeaders()
//        headers["Content-Type"] = "application/json"
//        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        
        var headers = HTTPHeaders()
        headers["X-AUTH-CLIENT"] = Constant.VeriffApiKey
        headers["Content-Type"] = "Content-Type: application/json"
      
        APIManager.shared.callPostAPI(serverURL: "https://api.veriff.me/v1/sessions", headers: headers, parameters: nil, success: { response in
//            var message = "msg"
            do {
                if let data = response.data {
                    let createVeriffSessionResponse = try JSONDecoder().decode(CreateVeriffSessionResponse.self, from: data)
                    success(createVeriffSessionResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    // Document Session
    func putSaveDocumentSession(id: String, success: @escaping (_ result: CreateDocumentSessionResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken

        APIManager.shared.callMultipartFormDataPutAPI(serverURL: ServerURL.documentSession, headers: headers, parameters: ["document_session_id": id], files: nil, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createDocumentSessionResponse = try JSONDecoder().decode(CreateDocumentSessionResponse.self, from: data)
                    success(createDocumentSessionResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //Apple Receiptverify
    func appleReceiptVerify(encodedReceipt: String, url:String, success: @escaping (_ result: [String:Any], _ statusCode: Int,_ response: Data) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
//        let base64Encode = Constant.appSpecificSharedSecret.base64Encoded() ?? ""
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
//        headers["Authorization"] = "Basic " + base64Encode // Replace with your shared secret
        let parameters = ["receipt-data": encodedReceipt,"password": Constant.appSpecificSharedSecret] as [String : Any]
        
        APIManager.shared.callRawParametersPostAPI(serverURL: url, headers: headers, rowparameters: parameters, success: { response in
            do {
                if let data = response.data {
                   if let jsonValue = try JSONSerialization.jsonObject(with: data) as? [String: Any], let statusCode = jsonValue["status"] as? Int {
                       success(jsonValue, statusCode, data)
                    }
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //User Update Approval Status
    func callUserUpdateApprovalStatus(parameters: Parameters? = nil, success: @escaping (_ result: CreateUserUpdateApprovalStatusResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json" //"application/x-www-form-urlencoded"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        
        APIManager.shared.callMultipartFormDataPutAPI(serverURL: ServerURL.userUpdateApprovalStatus, headers: headers, parameters: parameters, success: { response in
            print("response---- \(response)")
            do {
                if let data = response.data {
                    let createUserUpdateApprovalStatusResponse = try JSONDecoder().decode(CreateUserUpdateApprovalStatusResponse.self, from: data)
                    success(createUserUpdateApprovalStatusResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //SupplierSubscription Api
    func verifySubscriptionTransactionID(transactionIdentifier: String, success: @escaping (_ result: CreateSubscriptionTransactionIDResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.checkUserTransactionID+"\(transactionIdentifier)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createSubscriptionTransactionIDResponse = try JSONDecoder().decode(CreateSubscriptionTransactionIDResponse.self, from: data)
                    success(createSubscriptionTransactionIDResponse)
                }
            } catch {
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
    //SupplierSubscription Api
    func subscriptionOption(success: @escaping (_ result: CreateSubscriptionOptionResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        APIManager.shared.callGetAPI(serverURL: ServerURL.subscriptionOptions+"?device_type=ios", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createSubscriptionOptionResponse = try JSONDecoder().decode(CreateSubscriptionOptionResponse.self, from: data)
                    success(createSubscriptionOptionResponse)
                }
            } catch {
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    
//    POST : /api/user/verify-document
//    Request body params:
//    document_image
//    document_image_rear
//    user_image
//    (document_image_rear is optional)
    
    func verifyDocument(frontImage: UIImage?, backImage: UIImage?, userImage: UIImage?, parameters: Parameters? = nil,
                        success: @escaping (_ result: VerifyDocumentRequest?) -> Void,
                        failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        
        var headers = HTTPHeaders()
       // headers["Content-Type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        print("headers: ", headers)
        print("params: ", parameters ?? [:])
        print("api url: ", ServerURL.verifyDocument)
        let placeholder = UIImage(named: "placeholder_profile")?.pngData()
        var files = [String: UIImage]()
        if let front = frontImage {
            files["document_image"] = front
        }
        if let back = backImage,
              back.pngData() != placeholder {
               files["document_image_rear"] = back
           }
        if let user = userImage {
            files["user_image"] = user
        }
        
        APIManager.shared.callMultipartFormDataPostAPI(
            serverURL: ServerURL.verifyDocument,
            headers: headers,
            files: files.isEmpty ? nil : files, // send files only if there’s at least one
            success: { response in
                do {
                    if let data = response.data {
                                     let decodedResponse = try JSONDecoder().decode(VerifyDocumentRequest.self, from: data)
                                     success(decodedResponse)
                                 } else {
                                     success(nil)
                                 }
                } catch {
                    failure(LocalizedText.something_went_wrong.localized())
                }
            },
            failure: { error in
                failure(FailureMessage(error))
            }
        )
    }

    
    //referral-info
    func callReferralInfo(success: @escaping (_ result: CreateReferralInfoResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["content-type"] = "application/json"
        headers["Authorization"] = Prefs.shared.isAccessTokenType + " " + Prefs.shared.isAccessToken
        
        APIManager.shared.callGetAPI(serverURL: ServerURL.referralInfo, headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let createReferralInfoResponse = try JSONDecoder().decode(CreateReferralInfoResponse.self, from: data)
                    success(createReferralInfoResponse)
                }
            } catch {
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(LocalizedText.something_went_wrong.localized()))
        })
    }
}

extension APIServices {
    
    private func appLocalData(faq: String?, terms: String?, policy: String?) {
        if let faq = faq { Prefs.shared.isFAQ = faq }
        if let termsCondition = terms { Prefs.shared.isTermsCondition = termsCondition }
        if let privacyPolicy = policy { Prefs.shared.isPrivacyPolicy = privacyPolicy }
    }
    
    private func usersPrefsData(firstName: String?, lastName: String?, profileImage: String?, email: String?, currencySymbol:String?, documentSessionID: String?, addressCountry: String?) {
        if let firstName = firstName { Prefs.shared.isFirstName = firstName }
        if let lastName = lastName { Prefs.shared.isLastName = lastName }
        if let profileImage = profileImage { Prefs.shared.isProfileImage = profileImage }
        if let email = email { Prefs.shared.isEmail = email }
        if let currencySymbol = currencySymbol { Prefs.shared.isCurrencySymbol = currencySymbol }
        if let documentSessionID = documentSessionID { Prefs.shared.isVeriffSessionID = documentSessionID }
        if let addressCountry = addressCountry { Prefs.shared.isAddressCountry = addressCountry }
    }
    
    private func usersPrefsData(faq: String, sharelink:String, privacylink:String, termslink:String) {
        if faq.isEmpty == false {
            Prefs.shared.isFAQ = faq
        }
        if sharelink.isEmpty == false {
            Prefs.shared.isShareLink = sharelink
        }
        if privacylink.isEmpty == false {
            Prefs.shared.isPrivacyPolicy = privacylink
        }
        if termslink.isEmpty == false {
            Prefs.shared.isTermsCondition = termslink
        }
    }
    
    func convertDictionaryToJSON(_ dictionary: [String: Any]) -> String? {

       guard let jsonData = try? JSONSerialization.data(withJSONObject: dictionary, options: .prettyPrinted) else {
          print("Something is wrong while converting dictionary to JSON data.")
          return nil
       }

       guard let jsonString = String(data: jsonData, encoding: .utf8) else {
          print("Something is wrong while converting JSON data to JSON string.")
          return nil
       }

       return jsonString
    }
    
    func convertDataToJSON(data: NSData) -> AnyObject? {
        do {
            return try JSONSerialization.jsonObject(with: (data as Data)) as AnyObject
        } catch let myJSONError {
            print(myJSONError)
        }
        return nil
    }
    
 
    // Function to convert any value to UTF-8 encoded Data
    func convertToUTF8Data(value: Any) -> Data? {
        if let stringValue = value as? String {
            return stringValue.data(using: .utf8)
        } else if let nestedDict = value as? [String: Any] {
            // If the value is a nested dictionary, we convert its contents
            let convertedDict = convertDictionaryToUTF8Data(dict: nestedDict)
            return try? JSONSerialization.data(withJSONObject: convertedDict, options: [])
        }
        // Handle other types (e.g., Int, etc.)
        return nil
    }

    // Recursive function to convert dictionary to UTF-8 encoded Data
    func convertDictionaryToUTF8Data(dict: [String: Any]) -> [String: Data] {
        var utf8Dict: [String: Data] = [:]
        
        for (key, value) in dict {
            if let utf8Data = convertToUTF8Data(value: value) {
                utf8Dict[key] = utf8Data
            }
        }
        
        return utf8Dict
    }

    
}

//MARK: Here AutoComplete Api
extension APIServices {
    func getHereAutoCompleteList(keyword: String, success: @escaping (_ result: HereAutoCompleteItem?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        APIManager.shared.callGetAPI(serverURL: "https://autocomplete.search.hereapi.com/v1/autocomplete?q=\(keyword)&apiKey=\(Constant.HereApiKey)&limit=15", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let hereAutoCompleteItem = try JSONDecoder().decode(HereAutoCompleteItem.self, from: data)
                    success(hereAutoCompleteItem)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
    func getHerelookup(id: String, success: @escaping (_ result: HereLookupResponse?) -> Void, failure: @escaping (_ failureMsg: FailureMessage) -> Void) {
        var headers = HTTPHeaders()
        headers["Content-Type"] = "application/json"
        APIManager.shared.callGetAPI(serverURL: "https://autocomplete.search.hereapi.com/v1/lookup?id=\(id)&apiKey=\(Constant.HereApiKey)", headers: headers, parameters: nil, success: { response in
            do {
                if let data = response.data {
                    let hereLookup = try JSONDecoder().decode(HereLookup.self, from: data)
                    let hereLookupResponse = HereLookupResponse(lookup: hereLookup, lookupFailed: nil)
                    success(hereLookupResponse)
                }
            } catch {
//                failure(FailureMessage(error.localizedDescription))
                failure(LocalizedText.something_went_wrong.localized())
            }
        }, failure: { error in
            failure(FailureMessage(error))
        })
    }
}


extension String {

    func base64Encoded() -> String? {
        data(using: .utf8)?.base64EncodedString()
    }

    func base64Decoded() -> String? {
        guard let data = Data(base64Encoded: self) else { return nil }
        return String(data: data, encoding: .utf8)
    }
}
