//
//  ServiceSupplierViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import Foundation

class ServiceSupplierViewModel: ObservableObject {
    @Published var serviceSupplier: [SupplierModel] = []
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorMessage: String?
    
    private var limit: Int = 10
    private var page: Int = 0
  
    @Published var organization_ids: String?
    @Published var price_min: Double?
    @Published var price_max: Double?
    @Published var average_rating: Double?
    @Published var sort_by: String?
    @Published var sort_order: String?
    @Published var lat: Double?
    @Published var long: Double?
    @Published var range: Double = 1.0
    
    
    
    func callSupplierListApi(categoriesIds: [String], compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        
        let categories: String = categoriesIds.reduce("") { (accumulator, category) in
            return accumulator.isEmpty ? accumulator + category : accumulator + ",\(category)"
        }
       
        let requestDict = CreateSupplierListRequest(limit: limit, page: page, category_ids: categories, organization_ids: "", price_min: price_min ?? 0.0, price_max: price_max ?? 0.0, average_rating: average_rating ?? 0.0, sort_by: sort_by ?? "", sort_order: sort_order ?? "", lat: lat ?? 0.0, long: long ?? 0.0, range: range ?? 0.0)
        
        Task {
            APIServices.shared.callSupplierListApi(request: requestDict) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message
                    self?.isLoading = false
                    self?.serviceSupplier = response?.data ?? []
                    self?.showAlert = !((response?.statusCode ?? 0) == 200)
                }
                compilation(true)
            }
            failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error
                    self?.isLoading = false
                    self?.showAlert = true
                }
                compilation(false)
            }
        }
    }
    
    
  
}

