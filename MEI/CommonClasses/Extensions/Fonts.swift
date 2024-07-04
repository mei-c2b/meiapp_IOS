//
//  Fonts.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

class FontMontserrat {
    
    func light(size: CGFloat = 13.0) -> Font {
        return Font.custom("Montserrat-Light", size: size) //weight 300
    }
    
    func regular(size: CGFloat = 13.0) -> Font {
        return Font.custom("Montserrat-Regular", size: size) //weight 400
    }
    
    func medium(size: CGFloat = 14.0) -> Font {
        return Font.custom("Montserrat-Medium", size: size) //weight 500
    }
    
    func semiBold(size: CGFloat = 22.0) -> Font {
        return Font.custom("Montserrat-SemiBold", size: size) //weight 600
    }
    
    func bold(size: CGFloat = 16.0) -> Font {
        return Font.custom("Montserrat-Bold", size: size)//weight 700
    }
    
    func extraBold(size: CGFloat = 24.0) -> Font {
        return Font.custom("Montserrat-ExtraBold", size: size) //weight 800
    }
    
}
