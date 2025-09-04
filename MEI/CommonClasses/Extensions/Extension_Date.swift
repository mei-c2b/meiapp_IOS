//
//  Extension_Image.swift
//  MEI
//
//  Created by Visions  IOS on 27/09/24.
//

import SwiftUI
    
func formatedDateTo24String(_ date: Date) -> String {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "HH:mm"
    return dateFormatter.string(from: date)
}

func dateToString(_ date: Date, formate: String) -> String {
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = formate
    return dateFormatter.string(from: date)
}

extension String {
    
    
    var formattedChatDate: String {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        
        // Convert the string to a Date object
        if let date = dateFormatter.date(from: dateString) {
            // Set up a DateFormatter for the desired format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yy | HH:mm"
            let appLangCode = Prefs.shared.isSelectedAppLanguage.code
            outputFormatter.locale = Locale(identifier: appLangCode)
            
            // Convert the Date object back to a formatted string
            return outputFormatter.string(from: date)
        } else {
            
            return "Invalid date"
        }
    }
    
    var formattedBookingDate: String {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        
        // Convert the string to a Date object
        if let date = dateFormatter.date(from: dateString) {
            // Set up a DateFormatter for the desired format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yy | HH:mm"
            let appLangCode = Prefs.shared.isSelectedAppLanguage.code
            outputFormatter.locale = Locale(identifier: appLangCode)
            
            // Convert the Date object back to a formatted string
            return outputFormatter.string(from: date)
        } else {
            
            return ""//"Invalid date"
        }
    }
    
    var formattedOrderDate: String {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        
        // Convert the string to a Date object
        if let date = dateFormatter.date(from: dateString) {
            // Set up a DateFormatter for the desired format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yy | HH:mm"
            let appLangCode = Prefs.shared.isSelectedAppLanguage.code
            outputFormatter.locale = Locale(identifier: appLangCode)
            
            // Convert the Date object back to a formatted string
            return outputFormatter.string(from: date)
        } else {
            
            return "Invalid date"
        }
    }
    
    // NOT USED
    var formattedServiceTime: String {
//        let serviceTimeFormate: String = "HH:mm"
        let arrTimeComponets = self.split(separator: ":")
        
        if arrTimeComponets.count == 0 {
            return "Invalid Time"
        } else if arrTimeComponets.count == 1 {
            return "Invalid Time"
        } else if arrTimeComponets.count == 2 {
            if let hours = Int(arrTimeComponets[0]), let mintues = Int(arrTimeComponets[1]) {
                if hours == 0 && mintues != 0 {
                    return "\(hours).\((mintues*10)/60) \(LocalizedText.minutes.localized())"
                } else if hours == 1 && mintues == 0 {
                    return "\(hours).\((mintues*10)/60) \(LocalizedText.hours.localized())"
                } else if hours >= 1 && mintues != 0 {
                    return "\(hours).\((mintues*10)/60) \(LocalizedText.hours.localized())"
                } else {
                    return "Invalid Time"
                }
            } else {
                return "Invalid Time"
            }
        } else {
            return "Invalid Time"
        }
        
    }
    
    var formattedReviewDate: String {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        
        // Convert the string to a Date object
        if let date = dateFormatter.date(from: dateString) {
            // Set up a DateFormatter for the desired format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yy | HH:mm"
            let appLangCode = Prefs.shared.isSelectedAppLanguage.code
            outputFormatter.locale = Locale(identifier: appLangCode)
            // Convert the Date object back to a formatted string
            return outputFormatter.string(from: date)
        } else {
            
            return "Invalid date"
        }
    }
    
    var formattedHoldDate: String {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        
        // Convert the string to a Date object
        if let date = dateFormatter.date(from: dateString) {
            // Set up a DateFormatter for the desired format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd/MMM/yy"
            let appLangCode = Prefs.shared.isSelectedAppLanguage.code
            outputFormatter.locale = Locale(identifier: appLangCode)
            
            // Convert the Date object back to a formatted string
            return outputFormatter.string(from: date)
        } else {
            
            return ""//"Invalid date"
        }
    }
    
    // NOT USED
    var formattedReferralDateOld: String {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        
        // Convert the string to a Date object
        if let date = dateFormatter.date(from: dateString) {
            // Set up a DateFormatter for the desired format
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yy | HH:mm"
            
            // Convert the Date object back to a formatted string
            return outputFormatter.string(from: date)
        } else {
            
            return ""//"Invalid date"
        }
    }
    
    var formattedReferralDate: String {
        let dateString = self
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        if let date = dateFormatter.date(from: dateString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd MMM yy | HH:mm"
            let appLangCode = Prefs.shared.isSelectedAppLanguage.code
            outputFormatter.locale = Locale(identifier: appLangCode)
           
            
            return outputFormatter.string(from: date)
        } else {
            return ""
        }
    }

    
}


