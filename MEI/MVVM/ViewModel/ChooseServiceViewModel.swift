//
//  ChooseServiceViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 14/10/24.
//

import Foundation

class ChooseServiceViewModel: ObservableObject {
    @Published var services: [PortfolioItem] = []
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    func callSupplierServicesApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.callSupplierServicesApi(supplierID: supplierID, limit: 100, page: 0) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.services = response?.data ?? []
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
}
