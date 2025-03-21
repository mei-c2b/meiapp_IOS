//
//  HomeModel.swift
//  MEI
//
//  Created by Visions  IOS on 30/09/24.
//

import Foundation


struct CategoryModel: Codable{
    var categories: [Category]?
    var faq : String?
    var privacy_policy : String?
    var terms_and_conditions : String?
}

struct Category: Codable{
    var id : Int?
    var parent_id : Int?
    var name : String?
    var icon_path : String?
    var sub_categories : [SubCategory]?
}

struct SubCategory: Codable {
    var id : Int?
    var parent_id : Int?
    var name : String?
    var icon_path : String?
    var sub_categories : [CategorySubCategory]?
}

struct CategorySubCategory: Codable {
    var id : Int?
    var parent_id : Int?
    var name : String?
    var icon_path : String?
}
