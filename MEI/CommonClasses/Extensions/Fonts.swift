//
//  Fonts.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

class MeiFontMontserrat {
    
    static func light(size: CGFloat = 13.0) -> Font {
        return Font.custom("Montserrat-Light", size: size) //weight 300
    }
    
    static func regular(size: CGFloat = 13.0) -> Font {
        return Font.custom("Montserrat-Regular", size: size) //weight 400
    }
    
    static func medium(size: CGFloat = 13.0) -> Font { //abhi 300 13.0
        return Font.custom("Montserrat-Medium", size: size) //weight 500 14.0
    }
    
    static func semiBold(size: CGFloat = 13.0) -> Font { //abhi 400 13.0
        return Font.custom("Montserrat-SemiBold", size: size) //weight 600 22.0
    }
    
    static func bold(size: CGFloat = 16.0) -> Font {
        return Font.custom("Montserrat-Bold", size: size)//weight 700
    }
    
    static func extraBold(size: CGFloat = 22.0) -> Font { //abhi 600 22.0
        return Font.custom("Montserrat-ExtraBold", size: size) //weight 800 24.0
    }
    
}

struct Fonts {
    struct Montserrat {
        static let light = "Montserrat-Light"
        static let regular = "Montserrat-Regular"
        static let medium = "Montserrat-Medium"
        static let semiBold = "Montserrat-SemiBold"
        static let bold = "Montserrat-Bold"
        static let extraBold = "Montserrat-ExtraBold"
    }
}
