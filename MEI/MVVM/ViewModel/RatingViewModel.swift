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
    @Published var rating: Double = 1.0
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorMessage: String?
    
    func validate() -> Bool {
        var status = false
        
        if rating == 0.0 {
            errorMessage = LocalizedText.please_select_rating.localized()
        } else if textReview.isEmpty {
            errorMessage = LocalizedText.please_add_your_review.localized()
        } else if textReview.removeWhitespaces().isEmpty {
            errorMessage = LocalizedText.please_add_your_review.localized()
        } else {
            status = true
        }
        showAlert = !status
        return status
    }
    
 
    func createReview(isSupplier: Bool, orderID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        let requestDict = paramReview(request: CreateReviewRequest(review_text: textReview, rating_value: rating, review_anonymous: isAnonymous ? "1" : "0"))
        Task {
            isLoading = true
            APIServices.shared.callCreateReview(reviewType: isSupplier ? ReviewType.supplier.rawValue : ReviewType.customer.rawValue, orderID: orderID, parameters: requestDict, success: { response in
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
    
    private func paramReview(request: CreateReviewRequest) -> [String:Any] {
        var param = [String:Any]()
        param["rating_value"] = request.rating_value
        param["review_text"] = request.review_text
        param["review_anonymous"] = request.review_anonymous
        return param
    }
    
}
