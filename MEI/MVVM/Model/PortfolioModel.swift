//
//  PortfolioModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation

struct SupplierService {
    let id: String
    let service_image: String
    let service_name: String
    let estimate_time: String
    let creation_date: String
    let service_categories: [SupplierCategorySubCategory]
    
    init(id: String, service_image: String, service_name: String, estimate_time: String, creation_date: String, service_categories: [SupplierCategorySubCategory]) {
        self.id = id
        self.service_image = service_image
        self.service_name = service_name
        self.estimate_time = estimate_time
        self.creation_date = creation_date
        self.service_categories = service_categories
    }
}

struct SupplierCategorySubCategory {
    let category_id: String
    let category_name: String
    let sub_category_id: String
    let sub_category_name: String
}

struct ServiceCategory {
    let id: String
    let category_name: String
    let sub_categories: [ServiceSubCategory]
    
    init(id: String, category_name: String, sub_categories: [ServiceSubCategory]) {
        self.id = id
        self.category_name = category_name
        self.sub_categories = sub_categories
    }
}

struct ServiceSubCategory {
    let id: String
    let sub_category_name: String
}


