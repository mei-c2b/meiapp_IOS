//
//  ServiceSupplierViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import Foundation

class ServiceSupplierViewModel: ObservableObject {
    
    @Published var serviceSupplier: [String] = []
    
    func fetchServiceSupplier() {
        serviceSupplier = ["test","test","test","test","test","test","test","test","test","test"]
    }
  
}

