//
//  Extension_View.swift
//  MEI
//
//  Created by Visions  IOS on 11/07/24.
//

import SwiftUI

#if canImport(UIKit)
extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
    
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
           clipShape(RoundedCorner(radius: radius, corners: corners))
       }
    
    
    func createEncodedURL(from string: String) -> URL? {
        // Define allowed character set (e.g., URLQueryAllowedCharacterSet)
        let allowedCharacterSet = CharacterSet.urlQueryAllowed
        
        // Add percent encoding to the string
        guard let encodedString = string.addingPercentEncoding(withAllowedCharacters: allowedCharacterSet) else {
            print("Error: Could not encode the URL string.")
            return nil
        }
        
        // Create and return the URL
        return URL(string: encodedString)
    }
    
}
#endif

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

public extension UIApplication {

    static func dismissKeyboard() {
        let keyWindow = shared.connectedScenes
                .filter({$0.activationState == .foregroundActive})
                .map({$0 as? UIWindowScene})
                .compactMap({$0})
                .first?.windows
                .filter({$0.isKeyWindow}).first
        keyWindow?.endEditing(true)
    }
}
