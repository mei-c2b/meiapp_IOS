//
//  NetworkMonitor.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import Foundation
import Network

final class NetworkMonitor: ObservableObject {
    private let networkMonitor = NWPathMonitor()
    private let workerQueue = DispatchQueue(label: "Monitor")
//    @Published private(set) var isConnected = false
    
    init() {
        networkMonitor.pathUpdateHandler = { path in
//            self.isConnected = path.status == .satisfied
        }
        networkMonitor.start(queue: workerQueue)
    }
    
    func checkConnection() {
        networkMonitor.pathUpdateHandler = { path in
            if path.status == .satisfied {
//                    self.isConnected = true
            } else {
//                    self.isConnected = false
            }
        }
        networkMonitor.start(queue: workerQueue)
    }
}
