//
//  Extension_string.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import Foundation
import UIKit

extension String {
    
    func localizedStr(language:String) -> String {
        let path = Bundle.main.path(forResource: language, ofType: "lproj")
        let bundleName = Bundle(path: path!)
        return NSLocalizedString(self, tableName: nil, bundle: bundleName!, value: "", comment: "")
    }
    
    func localized() -> String {
//        let language = Prefs.shared.isSelectedAppLanguage
////        print(language)
//        let path = Bundle.main.path(forResource: language.code, ofType: "lproj")
//        let bundleName = Bundle(path: path!)
//        return NSLocalizedString(self, tableName: nil, bundle: bundleName!, value: "", comment: "")
        return self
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
    
    
    func calculateSize(font name: String, size: CGFloat) -> CGSize {
        // text
        let text = self

        // Define the font and other attributes
        let font = UIFont(name: name, size: size)
        let attributes: [NSAttributedString.Key: Any] = [NSAttributedString.Key.font: font]

        // Calculate the size of the text
        let size = (text as NSString).size(withAttributes: attributes)

        // Retrieve width and height
        let width = size.width
        let height = size.height
        
        return CGSize(width: width, height: height)
    }
    
    func safeAddingPercentEncoding(withAllowedCharacters allowedCharacters: CharacterSet) -> String? {
           let allowedCharacters = CharacterSet(bitmapRepresentation: allowedCharacters.bitmapRepresentation)
           return addingPercentEncoding(withAllowedCharacters: allowedCharacters)
       }
}

