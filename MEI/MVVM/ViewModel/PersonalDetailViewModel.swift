//
//  PersonalDetailViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import Foundation
import SwiftUI

class PersonalDetailViewModel: ObservableObject {
    @Published var firstName: String = ""
    @Published var lastName: String = ""
    @Published var companyName: String = ""
    @Published var address: String = ""
    @Published var apartmentzone: String = ""
    @Published var additionalDirection: String = ""
    @Published var city: String = ""
    
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @Published var alertMessage: String?
    
    
    func validate() -> Bool {
        var isValid: Bool = false
        if firstName.isEmpty {
            focusedField = .firstNameField
            alertMessage = LocalizedAlertText.please_enter_your_first_name
        } else if lastName.isEmpty {
            focusedField = .lastNameField
            alertMessage = LocalizedAlertText.please_enter_your_last_name
        } else if companyName.isEmpty {
            focusedField = .companyNameField
            alertMessage = LocalizedAlertText.please_enter_your_company_name
        } else if address.isEmpty {
            focusedField = .addressField
            alertMessage = LocalizedAlertText.please_select_your_address
        } else if apartmentzone.isEmpty {
            focusedField = .apartmentzoneField
            alertMessage = LocalizedAlertText.please_enter_your_apartmentzone_name
        } else if additionalDirection.isEmpty {
            focusedField = .additionalDirectionField
            alertMessage = LocalizedAlertText.please_enter_your_additional_direction
        } else if city.isEmpty {
            focusedField = .lastNameField
            alertMessage = LocalizedAlertText.please_enter_your_city_name
        } else {
            isValid = true
        }
        return isValid
    }
    
    func callPersonalDetailApi(compilation: @escaping (_ status: Bool) -> Void) {
        Prefs.shared.isDeviceToken = "1234567890"
        compilation(true)
    }
    
    //Response
    struct CreatePersonalDetailResponse: Codable {
        var token: String
        var company_name : String
        var first_name : String
        var last_name : String
        var email : String
        var password : String
        var gender : String
        var time_zone : String
    }
    
    //    private func signupPersonalDetailParams(request: CreateSignupRequest) -> [String:String] {
    //        var param: [String:String] = [:]
    //        param["company_name"] = request.company_name
    //        param["first_name"] = request.company_name
    //        param["last_name"] = request.company_name
    //        param["email"] = request.company_name
    //        param["password"] = request.company_name
    //        param["gender"] = request.company_name
    //        param["time_zone"] = request.company_name
    //        return param
    //    }
  
    
}
