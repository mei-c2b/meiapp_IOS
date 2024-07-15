//
//  ReceivedOrdersViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 15/07/24.
//

import Foundation

class ReceivedOrdersViewModel: ObservableObject {
    @Published var actualOrders: [OrderStatus] = []
    @Published var orders: [OrderStatus] = []
    @Published var searchText: String = ""
    
 
    func fetchOrders() {
        actualOrders = [
            (OrderStatus.accpeted),
            (OrderStatus.canceled),
            (OrderStatus.completed),
            (OrderStatus.completed),
            (OrderStatus.accpeted),
            (OrderStatus.pending),
            (OrderStatus.pending),
            (OrderStatus.accpeted),
            (OrderStatus.canceled),
            (OrderStatus.accpeted),
            (OrderStatus.completed)
        ]
        orders = actualOrders
    }
}
