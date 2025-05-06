//
//  RewardAndEarningModel.swift
//  MEI
//
//  Created by Visions  IOS on 05/05/25.
//

import Foundation

struct ReferredUser: Codable, Identifiable {
    var id = UUID()
    let name: String
    let points: Int
    let date: String
    
    init(name: String, points: Int, date: String) {
        self.name = name
        self.points = points
        self.date = date
    }
}

