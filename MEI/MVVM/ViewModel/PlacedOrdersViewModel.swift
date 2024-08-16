//
//  PlacedOrdersViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation

class PlacedOrdersViewModel: ObservableObject {
    @Published var actualOrders: [Order] = []
    @Published var orders: [Order] = []
    @Published var searchText: String = ""
    
 
    func fetchOrders() {
        actualOrders = [
            Order(user_name: "John", order_id: "#32133321", booking_date: "10 Jun 24", schedule_date: "15 Jun 24  |  10:00", price: 50.00, order_status: OrderStatus.pending),
            Order(user_name: "John", order_id: "#32133321", booking_date: "10 Jun 24", schedule_date: "15 Jun 24  |  10:00", price: 50.00, order_status: OrderStatus.completed),
            Order(user_name: "John", order_id: "#32133321", booking_date: "10 Jun 24", schedule_date: "15 Jun 24  |  10:00", price: 50.00, order_status: OrderStatus.accpeted),
            Order(user_name: "John", order_id: "#32133321", booking_date: "10 Jun 24", schedule_date: "15 Jun 24  |  10:00", price: 50.00, order_status: OrderStatus.canceled),
            Order(user_name: "John", order_id: "#32133321", booking_date: "10 Jun 24", schedule_date: "15 Jun 24  |  10:00", price: 50.00, order_status: OrderStatus.accpeted),
            Order(user_name: "John", order_id: "#32133321", booking_date: "10 Jun 24", schedule_date: "15 Jun 24  |  10:00", price: 50.00, order_status: OrderStatus.completed),
            Order(user_name: "John", order_id: "#32133321", booking_date: "10 Jun 24", schedule_date: "15 Jun 24  |  10:00", price: 50.00, order_status: OrderStatus.pending),
        ]
        orders = actualOrders
    }
}
