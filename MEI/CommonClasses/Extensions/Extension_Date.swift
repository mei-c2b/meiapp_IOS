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


