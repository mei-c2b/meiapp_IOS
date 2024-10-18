//
//  ReceivedOrderDetailsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 01/08/24.
//

import Foundation
import SwiftUITooltip

class ReceivedOrderDetailsViewModel: ObservableObject {
    
    @Published var actualOrderDetails: OrderDetails = OrderDetails()
    @Published var orderDetails:OrderDetails = OrderDetails()
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorMessage: String?
    var tooltipConfig = DefaultTooltipConfig()
        
    init() {
        self.tooltipConfig.backgroundColor = MeiColor.lightPink
        self.tooltipConfig.borderColor = .clear
        self.tooltipConfig.side = .left
    }
    
 
    func fetchPlaceOrderDetail(orderID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            APIServices.shared.getBooking(orderID: orderID, success: { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        if let data = response?.data {
                            self?.actualOrderDetails = data
                            self?.orderDetails = data
                        }
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                }
                compilation(response?.statusCode == 200)
            }, failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            })
        }
    } 
    
    
    func updateOrderDetail(orderID: Int, status: OrderStatus, request: CreateUpdateBookingAdditionalFeeRequest? = nil, compilation: @escaping (_ status: Bool) -> Void) {
        let requestDict = updateBookingParams(request: request, status: status)
        Task {
            isLoading = true
            APIServices.shared.callUpdateBooking(orderID: orderID, parameters: requestDict, success: { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        if let data = response?.data {
                            self?.actualOrderDetails = data
                            self?.orderDetails = data
                        }
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                }
                compilation(response?.statusCode == 200)
            }, failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            })
        }
    }

    private func updateBookingParams(request: CreateUpdateBookingAdditionalFeeRequest?, status: OrderStatus) -> [String:Any] {
        var params: [String:Any] = [:]
        if let request = request {
            params["additional_fee"] = request.additional_fee
            params["discount"] = request.discount
            params["additional_fee_reason"] = request.additional_fee_reason
            params["payment_mode"] = request.payment_mode
            params["status"] = request.status
        } else {
            params["additional_fee"] = orderDetails.additional_fee
            params["discount"] = orderDetails.discount
            params["additional_fee_reason"] = orderDetails.additional_fee_reason
            params["payment_mode"] = orderDetails.payment_mode
            params["status"] = status.rawValue
        }
        return params
    }
}
