//
//  Utility.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation

class Utility {
    
    func orderStatus(status intValue: Int) -> OrderStatus {
        switch intValue {
        case OrderStatus.pending.value:
            return OrderStatus.pending
        case OrderStatus.completed.value:
            return OrderStatus.completed
        case OrderStatus.canceled.value:
            return OrderStatus.canceled
        case OrderStatus.accpeted.value:
            return OrderStatus.accpeted
        default:
            return OrderStatus.pending
        }
    }
    
}
