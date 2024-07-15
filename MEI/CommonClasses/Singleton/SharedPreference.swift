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
    
    var isDeviceToken: String {
        set {
            defaults.setValue(newValue, forKey: deviceToken)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: deviceToken) ?? ""
        }
    }
  
    class var shared: Prefs {
        struct Static {
            static let instance = Prefs()
        }
      
        return Static.instance
    }
}




