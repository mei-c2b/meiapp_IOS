//
//  AvailabilityModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import Foundation

struct Availability {
    
    let id: String
    let day: String
    let status: Bool
    let slots: [Slot]
    
    init(id: String, day: String, status: Bool, slots: [Slot]) {
        self.id = id
        self.day = day
        self.status = status
        self.slots = slots
    }
   
}

struct Slot {
    
    let id: String
    let start_time: String
    let end_time: String
    let status: Bool
    let htmlString: String
    
    init(id: String, start_time: String, end_time: String, status: Bool, htmlString: String) {
        self.id = id
        self.start_time = start_time
        self.end_time = end_time
        self.status = status
        self.htmlString = htmlString
    }
   
}
