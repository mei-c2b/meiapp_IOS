//
//  Utility.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation
import AVFoundation
import GooglePlaces

class Utility {
    func extractUserID(from input: String) -> Int? {
        // Regular expression to match "user/number/info"
        let pattern = "user/(\\d+)/info"
        
        // Create a regular expression object
        let regex = try! NSRegularExpression(pattern: pattern, options: [])
        
        // Check if the input string matches the regular expression
        let range = NSRange(location: 0, length: input.utf16.count)
        if let match = regex.firstMatch(in: input, options: [], range: range) {
            // Extract the number from the match (group 1 corresponds to the captured digits)
            if let numberRange = Range(match.range(at: 1), in: input) {
                let numberString = String(input[numberRange])
                return Int(numberString)
            }
        }
        
        return nil // Return nil if no match is found
    }
    
    func matchesUserShareProfilePattern(_ input: String) -> Bool {
        // Regular expression pattern to match user/number/info
        let pattern = "user/\\d+/info"
        
        // Create a regular expression object
        let regex = try! NSRegularExpression(pattern: pattern, options: [])
        
        // Check if the input string matches the regular expression
        let range = NSRange(location: 0, length: input.utf16.count)
        let match = regex.firstMatch(in: input, options: [], range: range)
        
        // Return true if a match is found, otherwise false
        return match != nil
    }
    
//    func localizationTableName() -> String {
//        switch Prefs.shared.isSelectedAppLanguage.code {
//        case "de":
//            return "de.lproj"
//        case "en":
//            return "en.lproj"
//        case "es":
//            return "es.lproj"
//        case "pt":
//            return "pt.lproj"
//        case "fr":
//            return "fr.lproj"
//        case "it":
//            return "it.lproj"
//        default:
//            return "en.lproj"
//        }
//    }
    
//    func flagImageResource() -> ImageResource
//    {
//        switch Prefs.shared.isSelectedAppLanguage {
//        case "en": //english
//            return .en
//        case "fr": //french
//            return .fr
//        case "pt": //portuguese
//            return .pt
//        case "es": //spanish
//            return .es
//        case "it": //italian
//            return .it
//        case "de": //german
//            return .de
//        default:
//            return .en
//        }
//    }

    
//    func orderStatusData(_ status: String) -> (String,Color) {
//            switch status {
//            case OrderStatus.accpeted.rawValue:
//                return (LocalizedText.accepted.localized(),MeiColor.yellow)//"Accpeted"
//            case OrderStatus.pending.rawValue:
//                return (LocalizedText.pending.localized(),MeiColor.orange)//"Pending"
//            case OrderStatus.cancelled.rawValue:
//                return (LocalizedText.cancelled.localized(),MeiColor.red)//"Canceled"
//            case OrderStatus.complete.rawValue:
//                return (LocalizedText.completed.localized(),MeiColor.green)//"Completed"
//            case OrderStatus.paymentPending.rawValue:
//                return (LocalizedText.pending_payment.localized(),MeiColor.orange)//"Pending Payment"
//            case OrderStatus.confirmed.rawValue:
//                return (LocalizedText.confirmed.localized(),MeiColor.yellow)//"Confirmed"
//            case OrderStatus.completeClosed.rawValue:
//                return (LocalizedText.complete_closed.localized(),MeiColor.green)//"Complete Closed"
//            case OrderStatus.uncomplete.rawValue:
//                return (LocalizedText.incomplete.localized(),MeiColor.yellow)//"Completed"
//            case OrderStatus.uncompleteClosed.rawValue:
//                return (LocalizedText.incomplete_closed.localized(),MeiColor.yellow)//"In Complete"
//            case OrderStatus.supplierCompleted.rawValue:
//                return (LocalizedText.supplier_completed.localized(),MeiColor.yellow)//"Supplier Completed"
//            case OrderStatus.userCompleted.rawValue:
//                return (LocalizedText.completed.localized(),MeiColor.green)//"Completed"
//            case OrderStatus.rejected.rawValue:
//                return (LocalizedText.rejected.localized(),MeiColor.red)//"Rejected"
//            case OrderStatus.dispute.rawValue:
//                return (LocalizedText.in_dispute.localized(),MeiColor.red)//"In Dispute"
//            default:
//                return ("", .clear)
//            }
//     
//        
//    }
    
    func orderStatus(status: String) -> OrderStatus {
        switch status {
        case OrderStatus.pending.rawValue:
            return OrderStatus.pending
        case OrderStatus.complete.rawValue:
            return OrderStatus.complete
        case OrderStatus.cancelled.rawValue:
            return OrderStatus.cancelled
        case OrderStatus.accpeted.rawValue:
            return OrderStatus.accpeted
        case OrderStatus.paymentPending.rawValue:
            return OrderStatus.paymentPending
        case OrderStatus.confirmed.rawValue:
            return OrderStatus.confirmed
        case OrderStatus.completeClosed.rawValue:
            return OrderStatus.completeClosed
        case OrderStatus.uncomplete.rawValue:
            return OrderStatus.uncomplete
        case OrderStatus.uncompleteClosed.rawValue:
            return OrderStatus.uncompleteClosed
        case OrderStatus.supplierCompleted.rawValue:
            return OrderStatus.supplierCompleted
        case OrderStatus.userCompleted.rawValue:
            return OrderStatus.userCompleted
        case OrderStatus.rejected.rawValue:
            return OrderStatus.rejected
        case OrderStatus.dispute.rawValue:
            return OrderStatus.dispute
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
//        print(attributedString)
//        attributedString.font = MeiFontMontserrat.medium(size: 13.0)
        
        let newAttributedString = attributedString
        let color: UIColor = UIColor(named: "Gray") ?? .gray
        let font: UIFont = UIFont(name: "Montserrat-SemiBold", size: 13.0) ?? UIFont()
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
