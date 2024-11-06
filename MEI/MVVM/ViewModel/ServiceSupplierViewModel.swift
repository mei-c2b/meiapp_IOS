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
  
    @Published var countryName: String = (Locale.current.localizedString(forRegionCode: Locale.current.region?.identifier ?? "") ?? "")
    @Published var address: String?
    @Published var organization: Organization?
    @Published var region: Region?
    @Published var price_min: Double = Constant.supplierListFilterMinPrice
    @Published var price_max: Double = Constant.supplierListFilterMaxPrice
    @Published var average_rating: Double = 0.0
    @Published var sortBy: SortBy?
    @Published var sortOrder: SortOrder?
    @Published var latitude: Double?
    @Published var longitude: Double?
    @Published var range: Double = Constant.supplierListMaxRange
    
  
    func callSupplierListApi(categoriesIds: [String], compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        
        let categories: String = categoriesIds.reduce("") { (accumulator, category) in
            return accumulator.isEmpty ? accumulator + category : accumulator + ",\(category)"
        }
        
        let countriesIds: String = (region?.nationalities ?? []).reduce("") { (accumulator, country) in
            let id: String = country.id != nil ? "\(country.id!)" : ""
            return accumulator.isEmpty ? id : accumulator + ",\(id)"
        }
       
        let requestDict = CreateSupplierListRequest(limit: limit, page: page, category_ids: categories, organization_ids: organization?.id != nil ? "\(organization!.id!)" : "", country_ids: countriesIds, price_min: price_min, price_max: price_max, average_rating: average_rating, sort_by: sortBy?.rawValue ?? "", sort_order: sortOrder?.sortOrderText ?? "", lat: latitude ?? 0.0, long: longitude ?? 0.0, range: Double(Int(range)), address_country: countryName)
        
        Task {
            APIServices.shared.callSupplierListApi(request: requestDict) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.serviceSupplier.removeAll()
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

