//
//  RatingViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/10/24.
//

import SwiftUI

class RatingViewModel: ObservableObject {
    @Published var isAnonymous: Bool = false
    @Published var textReview: String = ""
    @Published var rating: Double = 0.0
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorMessage: String?
    
    func validate() -> Bool {
        var status = false
        
        if rating == 0.0 {
            errorMessage = ""
        } else if textReview.isEmpty {
            errorMessage = ""
        } else {
            status = true
        }
        showAlert = !status
        return status
    }
    
 
    func createReview(isSupplier: Bool, orderID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            APIServices.shared.callCreateReview(isSupplier: isSupplier, orderID: orderID, parameters: [:], success: { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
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
