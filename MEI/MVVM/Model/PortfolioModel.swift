//
//  PortfolioModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation

struct PortfolioItem: Codable {
    let id: Int?
    let currency_id: Int?
    let supplier_id: Int?
    let item_name: String?
    let item_unit: String?
    let item_quantity: Int?
    let item_price: Double?
    let status: String?
    let categories: [PortfolioItemCategories]?
    
    let currency_code: String?
    let currency_symbol: String?
    let item_image: String?
    let measurement_id: Int?
    let measurement_title: String?
    
    // Custom keys
    var selectedItem: String = ""
    var showItemDropDown: Bool = false
    var selectedItemIndex: Int?
    var selectedQuantity: Int = 0
    var selectedQuantityString: String = ""
    var hours: Int = 0
    var mintues: Int = 0
    var isSelected: Bool = false
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.currency_id = try container.decodeIfPresent(Int.self, forKey: .currency_id)
        self.supplier_id = try container.decodeIfPresent(Int.self, forKey: .supplier_id)
        self.item_name = try container.decodeIfPresent(String.self, forKey: .item_name)
        self.item_unit = try container.decodeIfPresent(String.self, forKey: .item_unit)
        self.item_quantity = try container.decodeIfPresent(Int.self, forKey: .item_quantity)
//        self.item_price = try container.decodeIfPresent(Double.self, forKey: .item_price)
        self.item_price = try Double(container.decodeIfPresent(String.self, forKey: .item_price) ?? "")
        self.status = try container.decodeIfPresent(String.self, forKey: .status)
        self.categories = try container.decodeIfPresent([PortfolioItemCategories].self, forKey: .categories)
        self.currency_code = try container.decodeIfPresent(String.self, forKey: .currency_code)
        self.currency_symbol = try container.decodeIfPresent(String.self, forKey: .currency_symbol)
        self.item_image = try container.decodeIfPresent(String.self, forKey: .item_image)
        self.measurement_id = try container.decodeIfPresent(Int.self, forKey: .measurement_id)
        self.measurement_title = try container.decodeIfPresent(String.self, forKey: .measurement_title)
        //custom keys to control dropdown for choose service
        self.selectedItem = ""
        self.showItemDropDown = false
        self.selectedItemIndex = nil
        self.selectedItemIndex = 0
        self.selectedQuantityString = ""
        self.isSelected = false
    }
    
}

struct PortfolioItemCategories: Codable {
    let category_id: Int?
    let category_name: String?
    let category_icon: String?
    let sub_category_id: Int?
    let sub_category_name: String?
}

struct MeasurementUnit: Codable {
    let id : Int?
    let title : String?
}
