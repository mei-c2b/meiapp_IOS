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
}
