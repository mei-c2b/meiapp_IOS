//
//  ReceivedOrdersViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 15/07/24.
//

import Foundation

class ReceivedOrdersViewModel: ObservableObject {
    @Published var actualOrders: [OrderModel] = []
    @Published var orders: [OrderModel] = []
    @Published var searchText: String = ""
    
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorMessage: String?
    
    private var limit: Int = 20
    private var page: Int = 0
    
    func callBookingsApi(compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            APIServices.shared.getBookings(isReceived: true, limit: limit, page: page, success: { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        if  self?.page == 0 {
                            self?.actualOrders = response?.data ?? []
                            self?.orders = response?.data ?? []
                        } else {
                            self?.actualOrders += response?.data ?? []
                            self?.orders += response?.data ?? []
                        }
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                    compilation(response?.statusCode == 200)
                }
            }, failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                    compilation(false)
                }
            })
        }
    }
    
}
