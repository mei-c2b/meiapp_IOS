//
//  CategoryModel.swift
//  MEI
//
//  Created by Visions  IOS on 04/10/24.
//

import Foundation

struct Category: Codable{
    var id : Int?
    var parent_id : String?
    var name : String?
    var icon_path : String?
    var sub_categories : [SubCategory]?
}
