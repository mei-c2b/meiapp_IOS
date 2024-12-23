//
//  SelectAppLanguageViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import Foundation

class SelectAppLanguageViewModel: ObservableObject {
    @Published var languages: [LanguageModel] = []
    @Published var progress: Double = 0.0
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
//    @Published var languages: [(ImageResource, String)] = [
//        (ImageResource.en, LocalizedText.english.localized()),
//        (ImageResource.fr, LocalizedText.french.localized()),
//        (ImageResource.pt, LocalizedText.portuguese.localized()),
//        (ImageResource.es, LocalizedText.spanish.localized()),
//        (ImageResource.it, LocalizedText.italian.localized()),
//        (ImageResource.de, LocalizedText.german.localized())
//    ]
//    
//    func reloadLanguages() {
//        languages = [
//            (ImageResource.en, LocalizedText.english.localized()),
//            (ImageResource.fr, LocalizedText.french.localized()),
//            (ImageResource.pt, LocalizedText.portuguese.localized()),
//            (ImageResource.es, LocalizedText.spanish.localized()),
//            (ImageResource.it, LocalizedText.italian.localized()),
//            (ImageResource.de, LocalizedText.german.localized())
//        ]
//    }
    
//    func callChangeLanguageApi(compilation: @escaping (_ status: Bool,_ message: String) -> Void) {
//        isLoading = true
//        Task {
//            let requestDict = changeLanguageParams(request: CreateChangeLanguageRequest(time_zone: "\(TimeZone.current.identifier)", fcm_token: "", device_type: "iOS", language_id: 0, ip_address: "0.0.0.0"))
//            APIServices.shared.callChangeLanguageApi(parameters: requestDict) { response in
//                DispatchQueue.main.async {
//                    //self.errorMessage = response?.message
//                    self.isLoading = false
//                }
//                if let response = response {
//                    print(response)
//                    compilation(response.statusCode == 200 ? true : false, response.message)
//                }
//            }
//        failure: { error in
//            print(error)
//            compilation(false, error)
//        }
//        }
//    }
    
    //Request
    private func changeLanguageParams(request: CreateChangeLanguageRequest) -> [String:Any] {
        var param: [String:Any] = [:]
        param["time_zone"] = request.time_zone
        param["fcm_token"] = request.fcm_token
        param["device_type"] = request.device_type
        param["language_id"] = request.language_id
        param["ip_address"] = request.ip_address
        return param
    }  
    
    func callLanguageApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
//            let requestDict = languageParams(request: CreateLanguageRequest(time_zone: "\(TimeZone.current.identifier)", fcm_token: "", device_type: "iOS", language_id: 1, ip_address: "0.0.0.0"))
            APIServices.shared.callLanguageApi(parameters: nil) { response in
                DispatchQueue.main.async {
                    self.errorMessage = response?.message
                    self.isLoading = false
                }
                if let response = response {
//                    print(response)
//                    compilation(response.statusCode == 200 ? true : false, response.message)
                    self.languages = response.data ?? []
                    compilation(true)
                }
            }
        failure: { error in
//            print(error)
                DispatchQueue.main.async {
                    self.errorMessage = error
                    self.isLoading = false
                    compilation(false)
                }
            }
        }
    }
    
    //Request
    private func languageParams(request: CreateLanguageRequest) -> [String:Any] {
        var param: [String:Any] = [:]
        param["time_zone"] = request.time_zone
        param["fcm_token"] = request.fcm_token
        param["device_type"] = request.device_type
        param["language_id"] = request.language_id
        param["ip_address"] = request.ip_address
        return param
    }
    
    func callUpdateLanguageApi(languageID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        DispatchQueue.main.async {
            self.isLoading = true
        }
        Task {
            APIServices.shared.callUpdateLanguage(languageID: languageID) { response in
                DispatchQueue.main.async {
                    self.errorMessage = response?.message
                    self.isLoading = false
                    compilation(response?.statusCode == 200 ? true : false)
                }
            }
            failure: { error in
                print(error)
                DispatchQueue.main.async {
                    self.errorMessage = error
                    self.isLoading = false
                    compilation(false)
                }
            }
        }
    }  
    
}
