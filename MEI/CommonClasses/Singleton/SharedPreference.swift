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
        
    var isOpenFirstTime: Bool {
        set {
            defaults.setValue(newValue, forKey: openFirstTime)
        }
        get {
            return defaults.bool(forKey: openFirstTime)
        }
    }
    
    var isSelectedAppLanguage: String {
        set {
            defaults.setValue(newValue, forKey: selectedAppLanguage)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: selectedAppLanguage) ?? "en"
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
  
    class var shared: Prefs {
        struct Static {
            static let instance = Prefs()
        }
      
        return Static.instance
    }
}



