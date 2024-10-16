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
    var formattedBookingDate: String {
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
            
            return "Invalid date"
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
            outputFormatter.dateFormat = "dd MMM yy"
            
            // Convert the Date object back to a formatted string
            return outputFormatter.string(from: date)
        } else {
            
            return "Invalid date"
        }
    }
}


