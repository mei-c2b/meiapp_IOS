//
//  Colors.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import UIKit
import SwiftUI

extension UIColor {
    convenience init(red: Int, green: Int, blue: Int) {
        let redValue = CGFloat(red) / 255.0
        let greenValue = CGFloat(green) / 255.0
        let blueValue = CGFloat(blue) / 255.0
        self.init(red: redValue, green: greenValue, blue: blueValue, alpha: 1.0)
    }
}

class MeiColor {
    static let black = Color("Black")
    static let gray = Color("Gray")
    static let green = Color("Green")
    static let lightPink = Color("LightPink")
    static let lightPink2 = Color("LightPink2")
    static let lightPink3 = Color("LightPink3")
    static let mediumRed = Color("MediumRed")
    static let mediumRed2 = Color("MediumRed2")
    static let orange = Color("Orange")
    static let red = Color("Red")
    static let yellow = Color("Yellow")
    static let white = Color("White")
    static let shadow = Color("Black").opacity(0.08)
    static let lightGray = Color("LightGray")
    static let lightGray3 = Color("LightGray3")
    static let slideSelected = Color("Red")
    static let slideUnselected = Color("Red").opacity(0.3)
    static let midRed = Color("MidRed")
    static let midLightGray = Color("MidLightGray")
    static let pink = Color("Pink")
    static let highlight = Color("highlight")
}

extension LinearGradient {
    static let buttonGradient = LinearGradient.linearGradient(Gradient(colors: [MeiColor.red, MeiColor.mediumRed]), startPoint: UnitPoint(x: 0.5, y: 0.0), endPoint: UnitPoint(x: 0.5, y: 1.0))
    static let gradient = LinearGradient.linearGradient(Gradient(colors: [MeiColor.red, MeiColor.mediumRed2]), startPoint: UnitPoint(x: 0.5, y: 0.0), endPoint: UnitPoint(x: 0.5, y: 1.0))
}
