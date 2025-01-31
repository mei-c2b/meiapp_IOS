//
//  ServiceSupplierViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import Foundation
import Combine

class ServiceSupplierViewModel: ObservableObject {
    @Published var serviceSupplier: [SupplierModel] = []
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorMessage: String?
    
    private var limit: Int = 10
    private var page: Int = 0
  
    @Published var countryName: String = ""//(Locale.current.localizedString(forRegionCode: Locale.current.region?.identifier ?? "") ?? "")
    @Published var userAddress: String?
    @Published var organization: Organization?
//    @Published var region: Region? // before use inside filter
    @Published var arrRegion: [Region] = []
    @Published var genderTag: Int?
    @Published var price_min: Double = Constant.supplierListFilterMinPrice
    @Published var price_max: Double = Constant.supplierListFilterMaxPrice
    @Published var average_rating: Double = 0.0
    @Published var sortBy: SortBy?
    @Published var sortOrder: SortOrder?
    @Published var latitude: Double?
    @Published var longitude: Double?
    @Published var range: Double = Constant.supplierListMaxRange
    
    // MARK: - Properties for cancellation of async tasks (if needed)
       private var cancellables = Set<AnyCancellable>() // If you are using Combine
       private var task: Task<Void, Never>? // To hold reference for async tasks if needed
    

    func callSupplierListApi(categoriesIds: [String], subCategoriesIds: [String], searchKeyword: String, compilation: @escaping (_ status: Bool) -> Void) {
        DispatchQueue.main.async { [self] in
            isLoading = true
        }
        
        let categories: String = categoriesIds.reduce("") { (accumulator, category) in
            return accumulator.isEmpty ? accumulator + category : accumulator + ",\(category)"
        }
        
        let subCategories: String = subCategoriesIds.reduce("") { (accumulator, subCategory) in
            return accumulator.isEmpty ? accumulator + subCategory : accumulator + ",\(subCategory)"
        }
        
        let arrCountries: [Country] = arrRegion.flatMap { $0.nationalities?.compactMap { $0 } ?? [] }
        let arrCountriesIds: [String] = arrCountries.compactMap({ $0.id != nil ? String($0.id!) : nil })
        let countriesIds: String = arrCountriesIds.reduce("") { (accumulator, country) in
            return accumulator.isEmpty ? accumulator + country : accumulator + ",\(country)"
        }
       
        let requestDict = CreateSupplierListRequest(limit: limit, page: page, category_ids: categories, organization_ids: organization?.id != nil ? "\(organization!.id!)" : "", country_ids: countriesIds, price_min: price_min, price_max: price_max, average_rating: average_rating, sort_by: sortBy?.rawValue ?? "", sort_order: sortOrder?.sortOrderText ?? "", lat: latitude ?? 0.0, long: longitude ?? 0.0, range: Double(Int(range)), address_country: countryName, category_search_keyword: searchKeyword, subcategory_ids: subCategories, genderTag: genderTag)
        
        // Cancel any previous async task (if needed)
        task?.cancel()

        task = Task {
//            APIServices.shared.callSupplierListApi(request: requestDict) { response in
            APIServices.shared.callSupplierListApi(request: requestDict, requestId: "service supplier list api") { response in
                DispatchQueue.main.async { [self] in
                    serviceSupplier.removeAll()
                    errorMessage = response?.message
                    isLoading = false
                    serviceSupplier = response?.data ?? []
                    showAlert = !((response?.statusCode ?? 0) == 200)
                }
                DispatchQueue.main.async {
                    compilation((response?.statusCode ?? 0) == 200)
                }
            }
            failure: { error in
                DispatchQueue.main.async { [self] in
                    errorMessage = error
                    isLoading = false
                    showAlert = true
                }
                DispatchQueue.main.async {
                    compilation(false)
                }
            }
        }
    }
    
    func cancelSupplierListApi() {
        APIManager.shared.cancelRequest(withRequestId: "service supplier list api")
    }
    
    // MARK: - Deinit Method for Manual Cleanup
        deinit {
            // Cancel any ongoing async task or subscription when the view model is deallocated
            task?.cancel()
            cancellables.removeAll() // Remove any Combine subscriptions if they exist
            print("ServiceSupplierViewModel has been deallocated")
        }
    
}


