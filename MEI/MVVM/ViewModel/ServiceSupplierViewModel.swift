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
    
    func callSupplierListApi(categoriesIds: [String], compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        
        let categories: String = categoriesIds.reduce("") { (accumulator, category) in
            return accumulator.isEmpty ? accumulator + category : accumulator + ",\(category)"
        }
       
        let requestDict: [String:Any] = createSupplierListParams(request: CreateSupplierListRequest(limit: 10, page: 0, category_ids: categories, organization_ids: "", price_min: 0.0, price_max: 0.0, average_rating: 0.0, sort_by: "name", sort_order: "asc", lat: 0.0, long: 0.0, range: 0.0))
        
        Task {
            APIServices.shared.callSupplierListApi(parameters: requestDict, limit: 10, page: 0, sortBy: "name", sortOrder: "asc") { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message
                    self?.isLoading = false
                    self?.serviceSupplier = response?.data ?? []
                    self?.showAlert = !((response?.statusCode ?? 0) == 200)
                    compilation(true)
                }
            }
            failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error
                    self?.isLoading = false
                    self?.showAlert = true
                    compilation(false)
                }
            }
        }
    }
    
    private func createSupplierListParams(request: CreateSupplierListRequest) -> [String: Any] {
        var params: [String: Any] = [:]
        params["category_ids"] = request.category_ids
//        params["sort_by"] = request.sort_by
//        params["sort_order"] = request.sort_order
//        params["limit"] = request.limit
//        params["page"] = request.page
//        params["lat"] = request.lat
//        params["long"] = request.long
        return params
    }
  
}

