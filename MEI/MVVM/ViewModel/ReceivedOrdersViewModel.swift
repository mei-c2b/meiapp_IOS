//
//  ReceivedOrdersViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 15/07/24.
//

import Foundation

class ReceivedOrdersViewModel: ObservableObject {
//    @Published var actualOrders: [OrderModel] = []
    @Published var orders: [OrderModel] = []
    
    @Published var searchText: String = ""
    @Published var orderStatus: OrderStatus?
    @Published var orderNumber: String?
    @Published var orderDate: Date?
    @Published var bookingDate: Date?
    @Published var sortBy: SortBy?
    @Published var sortOrder: SortOrder?
    
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorMessage: String?
    
    private var limit: Int = 10
    private var page: Int = 0
    private var total : Int = 0
    private var loadMoreData : Bool = false

    func callBookingsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        limit = 10
        page = 0
        total = 0
        let sortBy = (sortBy == .customerName ? "name" : sortBy?.rawValue)
        let request = CreateBookingRequest(booking_type: BookingType.received.text, page: "\(page)", limit: "\(limit)", order_status: orderStatus?.rawValue, order_number: orderNumber, order_date: orderDate, booking_date: bookingDate, sort_by: sortBy, sort_order: sortOrder?.sortOrderText, search: searchText)
        
        Task {
            APIServices.shared.getBookings(request: request, success: { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
//                        if  self?.page == 0 {
//                            self?.actualOrders = response?.data ?? []
                            self?.orders = response?.data ?? []
                            if response?.total != nil {
                                self?.total = (response?.total!)!
                            }
//                        } else {
//                            self?.actualOrders += response?.data ?? []
//                            self?.orders += response?.data ?? []
//                        }
                    } else {
//                        self?.actualOrders.removeAll()
                        self?.orders.removeAll()
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                }
                compilation(response?.statusCode == 200)
            }, failure: { error in
                DispatchQueue.main.async { [weak self] in
//                    self?.actualOrders.removeAll()
                    self?.orders.removeAll()
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            })
        }
    }
    
    func loadMoreReceivedOrders() {
        if loadMoreData {
            print("load more data already in progress")
        } else {
            if orders.count < total {
                
                page += 1
                isLoading = true
                loadMoreData = true
                let request = CreateBookingRequest(booking_type: BookingType.received.text, page: "\(page)", limit: "\(limit)", order_status: orderStatus?.rawValue, order_number: orderNumber, order_date: orderDate, booking_date: bookingDate, sort_by: sortBy?.rawValue, sort_order: sortOrder?.sortOrderText, search: searchText)
                
                Task {
                    APIServices.shared.getBookings(request: request, success: { response in
                        DispatchQueue.main.async { [weak self] in
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = response?.message
                            if response?.statusCode == 200 {
                                //                            if  self?.page == 0 {
                                //                                self?.actualOrders = response?.data ?? []
                                //                                self?.orders = response?.data ?? []
                                //                            } else {
//                                self?.actualOrders += response?.data ?? []
                                self?.orders += response?.data ?? []
                                //                            }
                            } else {
                                self?.page -= 1
                            }
                            self?.showAlert = !(response?.statusCode == 200)
                        }
                    }, failure: { error in
                        DispatchQueue.main.async { [weak self] in
                            self?.page -= 1
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = error
                            self?.showAlert = true
                        }
                    })
                }
            } else {
                print("already reached to end.")
            }
        }
    }
   
}
