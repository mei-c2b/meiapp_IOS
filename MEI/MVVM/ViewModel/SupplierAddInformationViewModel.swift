//
//  SupplierAddInformationViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 19/07/24.
//

import Foundation
import SwiftUI

class SupplierAddInformationViewModel: ObservableObject {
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
    
    @Published var latitude: Double = 0.0
    @Published var longitude: Double = 0.0
    
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @Published var alertMessage: String?
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    @Published var userInfo: User?
    
    func validate() -> Bool {
        var isValid: Bool = false
        if firstName.removeWhitespaces().isEmpty {
            focusedField = .firstNameField
            alertMessage = LocalizedAlertText.please_enter_your_first_name
//        } else if lastName.removeWhitespaces().isEmpty {
//            focusedField = .lastNameField
//            alertMessage = LocalizedAlertText.please_enter_your_last_name
        } else if (gender?.isEmpty == true) || (genderIndex == nil) {
//            focusedField = .genderField
            alertMessage = LocalizedAlertText.please_select_your_gender.localized()
//        } else if companyName.isEmpty {
//            focusedField = .companyNameField
//            alertMessage = LocalizedAlertText.please_enter_your_company_name
        } else if address.removeWhitespaces().isEmpty {
            focusedField = .addressField
            alertMessage = LocalizedAlertText.please_select_your_address
//        } else if apartmentzone.isEmpty {
//            focusedField = .apartmentzoneField
//            alertMessage = LocalizedAlertText.please_enter_your_apartmentzone_name
//        } else if additionalDirection.isEmpty {
//            focusedField = .additionalDirectionField
//            alertMessage = LocalizedAlertText.please_enter_your_additional_direction
//        } else if city.isEmpty {
//            focusedField = .lastNameField
//            alertMessage = LocalizedAlertText.please_enter_your_city_name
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
    
    func callSupplierAddInformationApi(compilation: @escaping (_ status: Bool) -> Void) {
        if userInfoChanged() {
            callUpdateUserApi { status in
                compilation(status)
            }
        } else {
            compilation(true)
        }
    }
    
    private func callUpdateUserApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        let params = CreateUpdateUserRequest(first_name: firstName, last_name: lastName, gender: "\(genderIndex != nil ? "\(genderIndex ?? 0)" : "")", company_name: companyName, address: address, apartment_zone: apartmentzone, additional_direction: additionalDirection, city: city, latitude: "\(latitude)", longitude: "\(longitude)", address_country: addressCountry)
        let reqestDict = updateUserParams(request: params)
        
        let img = UIImage(named: "placeholder_profile")! == image ? nil : image
        
//        APIServices().callUpdateUser(parameters: reqestDict) { response in
        APIServices().callUpdateUserWithProfile(parameters: reqestDict, profileImage: img) { response in
            DispatchQueue.main.async { [self] in
                isLoading = false
                errorMessage = response?.message ?? ""
                alertMessage = response?.message ?? ""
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
         param["gender"] = request.gender
         param["company_name"] = request.company_name
         param["address"] = request.address
         param["apartment_zone"] = request.apartment_zone
         param["additional_direction"] = request.additional_direction
         param["city"] = request.city
         param["latitude"] = "\(request.latitude)"
         param["longitude"] = "\(request.longitude)"
         param["address_country"] = request.address_country
         return param
     }
    
    func callProfileApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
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
}
