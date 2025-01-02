//
//  EditAccountViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import Foundation
import SwiftUI

class EditAccountViewModel: ObservableObject {
    @Published var image = UIImage(named: "placeholder_profile")!
    @Published var firstName: String = ""
    @Published var lastName: String = ""
    @Published var gender: String?
    @Published var genderIndex: Int?
    @Published var companyName: String = ""
    @Published var address: String = ""
    @Published var apartmentzone: String = ""
    @Published var additionalDirection: String = ""
    @Published var city: String = ""
    @Published var addressCountry: String = ""
    @Published var state: String = ""
    @Published var district: String = ""
    @Published var latitude: Double = 0.0
    @Published var longitude: Double = 0.0
 
    
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @Published var alertMessage: String?
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    private var userInfo: User?
    @Published var autocompleteAddress: HereLookup?
    
    func validate() -> Bool {
        var isValid: Bool = false
        if firstName.removeWhitespaces().isEmpty {
            focusedField = .firstNameField
            alertMessage = LocalizedAlertText.please_enter_your_first_name.localized()
//        } else if lastName.removeWhitespaces().isEmpty {
//            focusedField = .lastNameField
//            alertMessage = LocalizedAlertText.please_enter_your_last_name.localized()
//        } else if companyName.isEmpty {
//            focusedField = .companyNameField
//            alertMessage = LocalizedAlertText.please_enter_your_company_name.localized()
        } else if (gender?.isEmpty == true) || (genderIndex == nil) {
//            focusedField = .genderField
            alertMessage = LocalizedAlertText.please_select_your_gender.localized()
        } else if address.removeWhitespaces().isEmpty {
            focusedField = .addressField
            alertMessage = LocalizedAlertText.please_select_your_address.localized()
//        } else if apartmentzone.isEmpty {
//            focusedField = .apartmentzoneField
//            alertMessage = LocalizedAlertText.please_enter_your_apartmentzone_name.localized()
//        } else if additionalDirection.isEmpty {
//            focusedField = .additionalDirectionField
//            alertMessage = LocalizedAlertText.please_enter_your_additional_direction.localized()
//        } else if city.isEmpty {
//            focusedField = .lastNameField
//            alertMessage = LocalizedAlertText.please_enter_your_city_name.localized()
        } else {
            isValid = true
        }
        return isValid
    }
    
    private func userInfoChanged() -> Bool {
        var isChanged: Bool = true
        if UIImage(named: "placeholder_profile")! != image {
        } else if (userInfo?.first_name ?? Prefs.shared.isFirstName) != firstName {
        } else if (userInfo?.last_name ?? Prefs.shared.isLastName) != lastName {
        } else if Int(userInfo?.gender ?? "") != genderIndex {
//            gender = getGenderByTag(genderIndex)
        } else if (userInfo?.company_name ?? "") != companyName {
        } else if (userInfo?.address ?? "") != address {
        } else if (userInfo?.apartment_zone ?? "") != apartmentzone {
        } else if (userInfo?.additional_direction ?? "") != additionalDirection {
        } else if Double(userInfo?.latitude ?? "") ?? 0.0 != latitude {
        } else if (userInfo?.city ?? "") != city {
        } else {
            isChanged = false
        }
        return isChanged
    }
    
    func callEditAccountApi(compilation: @escaping (_ status: Bool) -> Void) {
        Task{
            if userInfoChanged() {
                callUpdateUserApi { status in
                    DispatchQueue.main.async {
                        compilation(status)
                    }
                }
            } else {
                DispatchQueue.main.async {
                    compilation(true)
                }
            }
        }
    }

    private func callUpdateUserApi(compilation: @escaping (_ status: Bool) -> Void) {
        DispatchQueue.main.async {
            self.isLoading = true
        }
        Task {
            let bookingAddress = userInfo?.booking_address_response ?? BookingAddress(city: "", countryCode: "", countryName: "", county: "", district: "", label: "", postalCode: "", state: "", stateCode: "")
            
            let updateBookingAddress = BookingAddress(city: autocompleteAddress?.address.city, countryCode: autocompleteAddress?.address.countryCode, countryName: autocompleteAddress?.address.countryName, county: autocompleteAddress?.address.county, district: autocompleteAddress?.address.district, label: autocompleteAddress?.address.label, postalCode: autocompleteAddress?.address.postalCode, state: autocompleteAddress?.address.state, stateCode: autocompleteAddress?.address.stateCode)
            let params = CreateUpdateUserRequest(first_name: firstName, last_name: lastName, gender: "\(genderIndex != nil ? "\(genderIndex ?? 0)" : "")", company_name: companyName, address: address, apartment_zone: apartmentzone, additional_direction: additionalDirection, city: city, latitude: "\(latitude)", longitude: "\(longitude)", address_country: addressCountry,booking_address_response: autocompleteAddress != nil ? updateBookingAddress : bookingAddress, state: state, district: district)
            let reqestDict = updateUserParams(request: params)
            
            let img = UIImage(named: "placeholder_profile")! == image ? nil : image
            
            APIServices().callUpdateUserWithProfile(parameters: reqestDict as! [String: Any], profileImage: img) { response in
                //        APIServices().callUpdateUser(parameters: reqestDict) { response in
                DispatchQueue.main.async { [self] in
                    isLoading = false
                    errorMessage = response?.message ?? ""
                    alertMessage = response?.message ?? ""
                }
                DispatchQueue.main.async {
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async { [self] in
                    isLoading = false
                    errorMessage = error
                    alertMessage = error
                }
                DispatchQueue.main.async {
                    compilation(false)
                }
            }
        }
    }
    //Request
     private func updateUserParams(request: CreateUpdateUserRequest) -> [String:Any] {
          var param: [String:Any] = [:]
          param["first_name"] = request.first_name
          param["last_name"] = request.last_name
          param["gender"] = request.gender
          param["company_name"] = request.company_name
          param["address"] = request.address
          param["apartment_zone"] = request.apartment_zone
          param["additional_direction"] = request.additional_direction
          param["city"] = request.city
          param["latitude"] = request.latitude
          param["longitude"] = request.longitude
          param["address_country"] = request.address_country
          param["state"] = request.state
          param["district"] = request.district
        
         var bookingAddressParam: [String:String] = [:]
         bookingAddressParam["city"] = request.booking_address_response.city ?? ""
         bookingAddressParam["countryCode"] = request.booking_address_response.countryCode ?? ""
         bookingAddressParam["countryName"] = request.booking_address_response.countryName ?? ""
         bookingAddressParam["county"] = request.booking_address_response.county ?? ""
         bookingAddressParam["district"] = request.booking_address_response.district ?? ""
         bookingAddressParam["label"] = request.booking_address_response.label ?? ""
         bookingAddressParam["postalCode"] = request.booking_address_response.postalCode ?? ""
         bookingAddressParam["state"] = request.booking_address_response.state ?? ""
         bookingAddressParam["stateCode"] = request.booking_address_response.stateCode ?? ""
        
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: bookingAddressParam, options: .prettyPrinted)
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print(jsonString)
                param["booking_address_response"] = jsonString
            }
        } catch {
            print("Error serializing JSON: \(error)")
        }
         
         return param
     }
//    //Request
//     private func updateUserParams(request: CreateUpdateUserRequest) -> [String:Any] {
//         var param: [String:Any] = [:]
//         param["first_name"] = request.first_name
//         param["last_name"] = request.last_name
//         param["gender"] = request.gender
//         param["company_name"] = request.company_name
//         param["address"] = request.address
//         param["apartment_zone"] = request.apartment_zone
//         param["additional_direction"] = request.additional_direction
//         param["city"] = request.city
//         param["latitude"] = request.latitude
//         param["longitude"] = request.longitude
//         param["address_country"] = request.address_country
//         return param
//     }
    
    func callProfileApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices().callProfile() { response in
                DispatchQueue.main.async { [self] in
                    isLoading = false
                    userInfo = response?.data
                    errorMessage = response?.message ?? ""
                    alertMessage = response?.message ?? ""
                    firstName = response?.data?.first_name ?? Prefs.shared.isFirstName
                    lastName = response?.data?.last_name ?? Prefs.shared.isLastName
                    genderIndex = Int("\(response?.data?.gender ?? "")")//getTagByGender(response?.data?.gender)
                    gender = getGenderByTag(genderIndex)
                    companyName = response?.data?.company_name ?? ""
                    address = response?.data?.address ?? ""
                    apartmentzone = response?.data?.apartment_zone ?? ""
                    additionalDirection = response?.data?.additional_direction ?? ""
                    latitude = Double(response?.data?.latitude ?? "") ?? 0.0
                    longitude = Double(response?.data?.longitude ?? "") ?? 0.0
                    city = response?.data?.city ?? ""
                }
                DispatchQueue.main.async {
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async { [self] in
                    isLoading = false
                    errorMessage = error
                    alertMessage = error
                }
                DispatchQueue.main.async {
                    compilation(false)
                }
            }
        }
    }
    
}
