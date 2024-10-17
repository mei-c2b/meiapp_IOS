//
//  PlacedOrderDetailsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 02/08/24.
//

import Foundation
import SwiftUITooltip

class PlacedOrderDetailsViewModel: ObservableObject {
    
    @Published var orderStatus : String = ""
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
