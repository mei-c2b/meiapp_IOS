//
//  SupplierPortfolioViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation

class SupplierPortfolioViewModel: ObservableObject {
//    @Published var actualSupplierServices: [SupplierService] = []
    @Published var supplierServices: [SupplierService] = []
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var deleteItemIndex: Int?
    @Published var deleteItemID: Int?
    
    func callPortfolioItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.getItemsApi { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
//                        self?.actualSupplierServices = response?.data ?? []
                        self?.supplierServices = response?.data ?? []
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                    compilation(false)
                }
            }

        }
    }
    
    func callPortfolioDeleteItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        if deleteItemID == nil || deleteItemIndex == nil {
            isLoading = false
            return
        }
        let id: Int = deleteItemID ?? 0
        Task {
            APIServices.shared.deleteItemsApi(itemID: id) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
//                        self?.actualSupplierServices = response?.data ?? []
//                        self?.supplierServices = response?.data ?? []
                    } else {
                        self?.showAlert = true
                    }
                    self?.showAlert = true
                    compilation(response?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                    self?.showAlert = true
                    compilation(false)
                }
            }

        }
    }
    
}


