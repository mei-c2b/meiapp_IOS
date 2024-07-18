//
//  Extension_string.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import Foundation

extension String {
    
    func localizedStr(language:String) -> String {
        let path = Bundle.main.path(forResource: language, ofType: "lproj")
        let bundleName = Bundle(path: path!)
        return NSLocalizedString(self, tableName: nil, bundle: bundleName!, value: "", comment: "")
    }
    
    func localized() -> String {
        let language = Prefs.shared.isSelectedAppLanguage
        let path = Bundle.main.path(forResource: language, ofType: "lproj")
        let bundleName = Bundle(path: path!)
        return NSLocalizedString(self, tableName: nil, bundle: bundleName!, value: "", comment: "")
    }
  
    func isValid(regexes: [String]) -> Bool {
        for regex in regexes {
            let predicate = NSPredicate(format: "SELF MATCHES %@", regex)
            if predicate.evaluate(with: self) == true {
                return true
            }
        }
        return false
    }
    
    func removeWhitespaces() -> String {
       let chr = self.components(separatedBy: .whitespaces)
       let resString = chr.joined()
       return resString
    }
    
//    func withColor(_ color: Color) -> AttributedString {
//        var attributedString = AttributedString(self)
//        attributedString.foregroundColor = color
//        return attributedString
//    }
    
    
}

