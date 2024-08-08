//
//  SupplierPortfolioViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation

class SupplierPortfolioViewModel: ObservableObject {
    @Published var actualSupplierServices: [SupplierService] = []
    @Published var supplierServices: [SupplierService] = []
    
    func fetchSupplierService() {
//        let sc2 = SupplierCategorySubCategory(category_id: "3465387", category_name: "Toys", sub_category_id: "4372209", sub_category_name: "Dolls")
//        let sc3 = SupplierCategorySubCategory(category_id: "3465687", category_name: "Art", sub_category_id: "4372039", sub_category_name: "Craft")
        
        actualSupplierServices = [
            SupplierService(id: "#514523413", service_image: "info", service_name: "Driver VIP", estimate_time: "10.00/Hourly", creation_date: "15 Jun 24  |  10:00", service_categories: [
                SupplierCategorySubCategory(category_id: "346587", category_name: "Transport", sub_category_id: "437209", sub_category_name: "Driver")
            ]),
            SupplierService(id: "#514523413", service_image: "info", service_name: "Driver VIP", estimate_time: "10.00/Hourly", creation_date: "15 Jun 24  |  10:00", service_categories: [
                SupplierCategorySubCategory(category_id: "346587", category_name: "Transport", sub_category_id: "437209", sub_category_name: "Driver"),
                SupplierCategorySubCategory(category_id: "34658d7", category_name: "Art", sub_category_id: "437d209", sub_category_name: "Gallery")
            ])
//            SupplierService(id: "#514523413", service_image: "info", service_name: "Driver VIP", estimate_time: "10.00/Hourly", creation_date: "15 Jun 24  |  10:00", service_categories: [sc2, sc3])
        ]
      
        self.supplierServices = self.actualSupplierServices
        
        
    }
    
}


