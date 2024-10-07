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


