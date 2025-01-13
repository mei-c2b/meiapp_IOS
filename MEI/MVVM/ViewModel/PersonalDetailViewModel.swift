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
    @Published var gender: String?
    @Published var genderIndex: Int?
    @Published var city: String = ""
    @Published var addressCountry: String = ""
    @Published var state: String = ""
    @Published var district: String = ""
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @Published var alertMessage: String?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    @Published var latitude: Double = 0.0
    @Published var longitude: Double = 0.0
    @Published var userInfo: User?
    
    func validate() -> Bool {
        var isValid: Bool = false
        if firstName.isEmpty {
            focusedField = .firstNameField
            alertMessage = LocalizedAlertText.please_enter_your_first_name.localized()
        } else if lastName.isEmpty {
            focusedField = .lastNameField
            alertMessage = LocalizedAlertText.please_enter_your_last_name.localized()
        } else if companyName.isEmpty {
            focusedField = .companyNameField
            alertMessage = LocalizedAlertText.please_enter_your_company_name.localized()
        } else if address.isEmpty {
            focusedField = .addressField
            alertMessage = LocalizedAlertText.please_select_your_address.localized()
        } else if apartmentzone.isEmpty {
            focusedField = .apartmentzoneField
            alertMessage = LocalizedAlertText.please_enter_your_apartmentzone_name.localized()
        } else if additionalDirection.isEmpty {
            focusedField = .additionalDirectionField
            alertMessage = LocalizedAlertText.please_enter_your_additional_direction.localized()
        } else if city.isEmpty {
            focusedField = .lastNameField
            alertMessage = LocalizedAlertText.please_enter_your_city_name.localized()
        } else {
            isValid = true
        }
        return isValid
    }
    
    func callUpdateUserApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        let bookingAddress = BookingAddress(city: userInfo?.booking_address_response?.city, countryCode: userInfo?.booking_address_response?.countryCode, countryName: userInfo?.booking_address_response?.countryName, county: userInfo?.booking_address_response?.county, district: userInfo?.booking_address_response?.district, label: userInfo?.booking_address_response?.label, postalCode: userInfo?.booking_address_response?.postalCode, state: userInfo?.booking_address_response?.state, stateCode: userInfo?.booking_address_response?.stateCode)
        let params = CreateUpdateUserRequest(first_name: firstName, last_name: lastName, gender: gender ?? "", company_name: companyName, address: address, apartment_zone: apartmentzone, additional_direction: additionalDirection, city: city,latitude: "\(latitude)", longitude: "\(latitude)", address_country: addressCountry,booking_address_response: bookingAddress,state: state, district: district)
        let reqestDict = updateUserParams(request: params)
        
//        APIServices().callUpdateUser(parameters: reqestDict) { response in
        APIServices().callUpdateUserWithProfile(parameters: reqestDict, profileImage: nil) { response in
            DispatchQueue.main.async { [self] in
                isLoading = false
                errorMessage = response?.message ?? ""
                alertMessage = response?.message ?? ""
                userInfo = response?.data
            }
            compilation(response?.statusCode == 200)
        } failure: { error in
            DispatchQueue.main.async { [self] in
                isLoading = false
                errorMessage = error
                alertMessage = error
            }
            compilation(false)
        }
    }
    
   //Request
        private func updateUserParams(request: CreateUpdateUserRequest) -> [String:String] {
            var param: [String:String] = [:]
            param["first_name"] = request.first_name
            param["last_name"] = request.last_name
            param["company_name"] = request.company_name
            param["address"] = request.address
            param["apartment_zone"] = request.apartment_zone
            param["additional_direction"] = request.additional_direction
            param["city"] = request.city
            param["address_country"] = request.address_country
            return param
        }
  
    
}
