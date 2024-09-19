////
////  LanguageManager.swift
////  MEI
////
////  Created by Visions  IOS on 09/08/24.
////
//
//import Foundation
////
////class LanguageManager: ObservableObject {
////    @Published var currentLanguage: String {
////        didSet {
////            UserDefaults.standard.set(currentLanguage, forKey: "AppLanguage")
////            Bundle.setLanguage(currentLanguage)
////        }
////    }
////    
////    init() {
////        if let savedLanguage = UserDefaults.standard.string(forKey: "AppLanguage") {
////            currentLanguage = savedLanguage
////        } else {
////            currentLanguage = Locale.preferredLanguages.first ?? "en"
////        }
////    }
////}
////
////extension Bundle {
////    private static var bundle: Bundle!
////
////    class func setLanguage(_ language: String) {
//// 
////        let path = Bundle.main.path(forResource: language, ofType: "lproj")
////        if let path = path {
////            bundle = Bundle(path: path) ?? Bundle.main
////        }
////    }
////
////    public class func localizedString(forKey key: String, value: String?, table tableName: String?) -> String {
////        return bundle.localizedString(forKey: key, value: value, table: tableName)
////    }
////}
//
//public enum SelectedLanguage: String {
//    case english = "en"
//    case french = "fr"
//    case portuguese = "pt"
//    case spanish = "es"
//    case italian = "it"
//    case german = "de"
//}
//
////public class LocalizationManager {
////    // MARK: - Variables
////    public static let shared = LocalizationManager()
////    
////    public var language: SelectedLanguage {
////        get {
////            guard let languageString = UserDefaults.standard.string(forKey: "selectedLanguage") else {
////                saveLanguage(.english)
////                return .english  // First-time users would see Lithuanian language
////            }
////            // In other cases, a language saved in UserDefaults would be returned instead
////            return SelectedLanguage(rawValue: languageString) ?? .english
////        } set {
////            if newValue != language {
////                saveLanguage(newValue) // Here we update the language
////            }
////        }
////    }
////    
////    // MARK: - Init
////    public init() { }
////    
////    // MARK: - Methods
////    private func saveLanguage(_ language: SelectedLanguage) {
////        UserDefaults.standard.setValue(language.rawValue, forKey: "selectedLanguage")
////        UserDefaults.standard.set([language.rawValue], forKey: "AppleLanguages") // Set the device's app language
////        UserDefaults.standard.synchronize() // Optional as Apple does not recommend doing this
////    }
////}
//
//extension String {
//    public func localized(_ language: SelectedLanguage) -> String {
//        print("SelectedLanguage: \(language)")
//        guard let path = Bundle.main.path(forResource: language.rawValue, ofType: "lproj"),
//              let bundle = Bundle(path: path) else {
//            print("Failed to find path for language: \(language.rawValue)")
//            return self
//        }
//        return NSLocalizedString(self, bundle: bundle, comment: "")
//    }
//}
//
//
//import SwiftUI
//
//public class LocalizationManager: ObservableObject { // Mark the class as ObservableObject
//    // MARK: - Variables
//    public static let shared = LocalizationManager()
//    @AppStorage("selectedLanguage") private var languageString: String = SelectedLanguage.english.rawValue // First-time users would see Lithuanian language
//    @Published public var language: SelectedLanguage = .english { // Match the initial language with languageString
//        didSet {
//            languageString = language.rawValue // We save the updated language's code into storage
//            UserDefaults.standard.set([language.rawValue], forKey: "AppleLanguages") // Set the device's app language
//            UserDefaults.standard.synchronize() // Optional as Apple does not recommend doing this
//        }
//    }
//    
//    // MARK: - Init
//    public init() {
//        // Added selected language initialization
//        if let selectedLanguage = SelectedLanguage(rawValue: languageString) {
//            language = selectedLanguage
//        }
//    }
//    
//    
//}
