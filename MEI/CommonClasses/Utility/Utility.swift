//
//  Utility.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation
import AVFoundation

class Utility {
    
    func flagImageResource() -> ImageResource
    {
        switch Prefs.shared.isSelectedAppLanguage {
        case "en": //english
            return .languageEnglish
        case "fr": //french
            return .languageFrench
        case "pt": //portuguese
            return .languagePortuhuese
        case "es": //spanish
            return .languageSpanish
        case "it": //italian
            return .languageItalian
        case "de": //german
            return .languageGerman
        default:
            return .languageEnglish
        }
    }

    
    func orderStatus(status intValue: Int) -> OrderStatus {
        switch intValue {
        case OrderStatus.pending.value:
            return OrderStatus.pending
        case OrderStatus.completed.value:
            return OrderStatus.completed
        case OrderStatus.canceled.value:
            return OrderStatus.canceled
        case OrderStatus.accpeted.value:
            return OrderStatus.accpeted
        default:
            return OrderStatus.pending
        }
    }
    
    func isCameraAvailable() -> Bool {
        return UIImagePickerController.isSourceTypeAvailable(.camera)
    }
    
}

import SwiftUI
extension String {
    func underline(font: Font, underlineStyle: NSUnderlineStyle, color: Color) ->  AttributedString {
        
        var attributedString = AttributedString(self)
        attributedString.foregroundColor = color
        attributedString.font = font
        attributedString.underlineStyle = underlineStyle

        return attributedString
    }
}

import Foundation
import UIKit
extension NSAttributedString {
    convenience init?(html: String) {
        guard let data = html.data(using: .utf8) else {
            return nil
        }
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        guard let attributedString = try? NSMutableAttributedString(data: data, options: options, documentAttributes: nil) else {
            return nil
        }
        print(attributedString)
//        attributedString.font = MeiFontMontserrat.medium(size: 13.0)
        
        let newAttributedString = attributedString
        let color = UIColor(named: "Gray")
        let font = UIFont(name: "Montserrat-SemiBold", size: 13.0)
        let attributes: [NSAttributedString.Key: Any] = [NSAttributedString.Key.font: font, NSAttributedString.Key.foregroundColor: color]
        
        newAttributedString.addAttributes(attributes, range: NSRange(location: 0, length: newAttributedString.length))
        
//        self.init(attributedString: attributedString)
        self.init(attributedString: newAttributedString)
    }
}

struct AttributedText: UIViewRepresentable {
    var html: String
    @State var numberOfLines: Int?
    
    func makeUIView(context: Context) -> UILabel {
        let label = PaddedLabel()
        if let numberOfLines = numberOfLines {
            label.numberOfLines = numberOfLines
        } else {
            label.numberOfLines = 0
        }
        label.textAlignment = .left
        label.lineBreakMode = .byWordWrapping
        label.setContentHuggingPriority(.defaultHigh, for: .vertical)
//        label.font = UIFont(name: "Montserrat-SemiBold", size: 13.0)
//        label.setContentHuggingPriority(.defaultHigh, for: .horizontal)
//        label.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return label
    }
    
    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.attributedText = NSAttributedString(html: html)
    }
}


// Specify the decimal place to round to using an enum
public enum RoundingPrecision {
    case ones
    case tenths
    case hundredths
}

// Round to the specific decimal place
public func preciseRound(
    _ value: Double,
    precision: RoundingPrecision = .ones) -> Double
{
    switch precision {
    case .ones:
        return round(value)
    case .tenths:
        return round(value * 10) / 10.0
    case .hundredths:
        return round(value * 100) / 100.0
    }
}
