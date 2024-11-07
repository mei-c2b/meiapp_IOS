//
//  MyPortfolioViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import SwiftUI

class MyPortfolioViewModel: ObservableObject {
    @Published var portfolio: [PortfolioItem] = []
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    
//    func callPortfolioItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
//        isLoading = true
//        Task {
//            APIServices.shared.getItemsApi { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = response?.message
//                    if response?.statusCode == 200 {
//                        self?.portfolio = response?.data ?? []
//                    }
//                }
//                compilation(response?.statusCode == 200)
//            } failure: { failureMsg in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = failureMsg
//                }
//                compilation(false)
//            }
//
//        }
//    }
    
    func callPortfolioItemsApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.getItemsApi(request: CreatePortfolioItemsRequest(supplier_id: supplierID, limit: 10, page: 0)) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.portfolio = response?.data ?? []
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                }
                compilation(false)
            }

        }
    }
    
}
