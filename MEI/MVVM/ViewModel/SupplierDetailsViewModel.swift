//
//  SupplierDetailsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import Foundation

class SupplierDetailsViewModel: ObservableObject {
    @Published var supplierInfo: UserInfoModel?
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    func callSupplierInfoApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            APIServices.shared.callSupplierInfo(supplierID: supplierID) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.supplierInfo = response?.data
                        Prefs.shared.isSupplierAccount = response?.data?.is_supplier ?? false
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            }
        }
    }
}
