//
//  SupplierPortfolioViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 22/07/24.
//

import Foundation

class SupplierPortfolioViewModel: ObservableObject {
    @Published var supplierServices: [PortfolioItem] = []
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var deleteItemIndex: Int?
    @Published var deleteItemID: Int?
    private var limit: Int = 10
    private var page: Int = 0
    private var total : Int = 0
    private var loadMoreData : Bool = false
    
    deinit {
           print("SupplierPortfolioViewModel has been deallocated")
       }
    
    func callPortfolioItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        page = 0
        Task {
            APIServices.shared.getItemsApi(limit: limit, page: page) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.supplierServices = response?.data ?? []
                        if response?.total != nil {
                            self?.total = (response?.total!)!
                        }
                    } else {
                        self?.supplierServices.removeAll()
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
    
    func loadMorePortfolioItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        if loadMoreData {
            print("load more data already in progress")
        } else {
            if supplierServices.count < total {
                isLoading = true
                loadMoreData = true
                page += 1
                Task {
                    APIServices.shared.getItemsApi(limit: limit, page: page) { response in
                        DispatchQueue.main.async { [weak self] in
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = response?.message
                            if response?.statusCode == 200 {
                                self?.supplierServices += response?.data ?? []
                            } else {
                                self?.page -= 1
                            }
                        }
                        compilation(response?.statusCode == 200)
                    } failure: { failureMsg in
                        DispatchQueue.main.async { [weak self] in
                            self?.page -= 1
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = failureMsg
                        }
                        compilation(false)
                    }
                    
                }
            } else {
                print("already reached to end.")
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
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                    self?.showAlert = true
                }
                compilation(false)
            }
        }
    }
    
}


