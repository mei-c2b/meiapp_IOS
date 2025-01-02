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
    private var limit: Int = 10
    private var page: Int = 0
    private var total : Int = 0
    private var loadMoreData : Bool = false
    
    func callPortfolioItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        page = 0
        Task {
            APIServices.shared.getItemsApi(limit: limit, page: page) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.portfolio = response?.data ?? []
                        if response?.total != nil {
                            self?.total = (response?.total!)!
                        }
                    } else {
                        self?.portfolio.removeAll()
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                    self?.portfolio.removeAll()
                    compilation(false)
                }
            }

        }
    }
    
    func callPortfolioItemsApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        page = 0
        Task {
            APIServices.shared.getItemsApi(request: CreatePortfolioItemsRequest(supplier_id: supplierID, limit: limit, page: page)) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.loadMoreData = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.portfolio = response?.data ?? []
                        if response?.total != nil {
                            self?.total = (response?.total!)!
                        }
                    } else {
                        self?.portfolio.removeAll()
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.loadMoreData = false
                    self?.errorMessage = failureMsg
                    self?.portfolio.removeAll()
                    compilation(false)
                }
            }
        }
    }
    
    func loadMorePortfolioItemsApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        if loadMoreData {
            print("load more data already in progress")
        } else {
            if portfolio.count < total {
                isLoading = true
                loadMoreData = true
                page += 1
                Task {
                    APIServices.shared.getItemsApi(request: CreatePortfolioItemsRequest(supplier_id: supplierID, limit: limit, page: page)) { response in
                        DispatchQueue.main.async { [weak self] in
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = response?.message
                            if response?.statusCode == 200 {
                                self?.portfolio += response?.data ?? []
                            } else {
                                self?.page -= 1
                            }
                            self?.showAlert = !(response?.statusCode == 200)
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
    
    func loadMorePortfolioItemsApi(compilation: @escaping (_ status: Bool) -> Void) {
        if loadMoreData {
            print("load more data already in progress")
        } else {
            if portfolio.count < total {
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
                                self?.portfolio += response?.data ?? []
                            } else {
                                self?.page -= 1
                            }
                            compilation(response?.statusCode == 200)
                            self?.showAlert = !(response?.statusCode == 200)
                        }
                    } failure: { failureMsg in
                        DispatchQueue.main.async { [weak self] in
                            self?.page -= 1
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = failureMsg
                            compilation(false)
                        }
                    }
                }
            } else {
                print("already reached to end.")
            }
        }
    }
    
}
