//
//  SharedPreference.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import Foundation
import SwiftUI
import UIKit

class Prefs
{
    private let defaults = UserDefaults.standard
    //UserDefaults keys
    private let openFirstTime = "openFirstTime"
    private let selectedAppLanguage = "selectedAppLanguage"
    private let deviceToken = "deviceToken"
    private let accessTokenType = "accessTokenType"
    private let accessToken = "access_token"
    private let languageScreen = "languageScreen"
    private let onboardingScreen = "onboardingScreen"
    private let email = "email"
    private let firstName = "first_name"
    private let lastName = "last_name"
    private let profileImage = "profile_img"
    private let sendPushNotification = "send_push_notification"
    private let supplierAccount = "is_supplier"
        
    var isOpenFirstTime: Bool {
        set {
            defaults.setValue(newValue, forKey: openFirstTime)
        }
        get {
            return defaults.bool(forKey: openFirstTime)
        }
    }
    
    var isSelectedAppLanguage: LanguageModel {
        set {
            
            let encoder = JSONEncoder()
            if let encoded = try? encoder.encode(newValue) {
                let defaults = UserDefaults.standard
                defaults.set(encoded, forKey: selectedAppLanguage)
            }
            
//            defaults.setValue(newValue, forKey: selectedAppLanguage)
            defaults.synchronize()
        }
        get {
            
            if let savedLanguage = defaults.object(forKey: selectedAppLanguage) as? Data {
                let decoder = JSONDecoder()
                if let loadedLanguage = try? decoder.decode(LanguageModel.self, from: savedLanguage) {
//                    print(loadedLanguage.name)
                    return loadedLanguage
                } else {
                    return LanguageModel(id: 1, name: "English", code: "en", icon: "static/icons/languages/en.svg", default_language: true)
                }
            } else {
                return LanguageModel(id: 1, name: "English", code: "en", icon: "static/icons/languages/en.svg", default_language: true)
            }
            
//            return defaults.string(forKey: selectedAppLanguage) ?? "en"
        }
    }
    
    var isLanguageScreen: Bool {
        set {
            defaults.setValue(newValue, forKey: languageScreen)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: languageScreen)
        }
    }
    
    var isOnboardingScreen: Bool {
        set {
            defaults.setValue(newValue, forKey: onboardingScreen)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: onboardingScreen)
        }
    }
    
    var isDeviceToken: String {
        set {
            defaults.setValue(newValue, forKey: deviceToken)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: deviceToken) ?? ""
        }
    }
    
    var isAccessTokenType: String {
        set {
            defaults.setValue(newValue, forKey: accessTokenType)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: accessTokenType) ?? ""
        }
    }
    
    var isAccessToken: String {
        set {
            defaults.setValue(newValue, forKey: accessToken)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: accessToken) ?? ""
        }
    }
    
    var isEmail: String {
        set {
            defaults.setValue(newValue, forKey: email)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: email) ?? ""
        }
    }
    
    var isFirstName: String {
        set {
            defaults.setValue(newValue, forKey: firstName)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: firstName) ?? ""
        }
    }
    
    var isLastName: String {
        set {
            defaults.setValue(newValue, forKey: lastName)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: lastName) ?? ""
        }
    }
    
    var isProfileImage: String {
        set {
            defaults.setValue(newValue, forKey: profileImage)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: profileImage) ?? ""
        }
    }
    
    var isSendPushNotification: Bool {
        set {
            defaults.setValue(newValue, forKey: sendPushNotification)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: sendPushNotification)
        }
    }
    
    var isSupplierAccount: Bool {
        set {
            defaults.setValue(newValue, forKey: supplierAccount)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: supplierAccount)
        }
    }
  
    class var shared: Prefs {
        struct Static {
            static let instance = Prefs()
        }
      
        return Static.instance
    }
}



