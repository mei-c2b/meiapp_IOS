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
    static let greenray = Color("Green")
    static let lightPink = Color("LightPink")
    static let mediumRed = Color("MediumRed")
    static let orange = Color("Orange")
    static let red = Color("Red")
    static let yellow = Color("Yellow")
}
