//
//  HomeModel.swift
//  MEI
//
//  Created by Visions  IOS on 30/09/24.
//

import Foundation

struct SubCategory: Codable {
    var id : Int?
    var parent_id : String?
    var name : String?
    var icon_path : String?
    var SubSubCategories : [SubSubCategory]?
}

struct SubSubCategory: Codable {
    var id : Int?
    var parent_id : String?
    var name : String?
    var icon_path : String?
}
