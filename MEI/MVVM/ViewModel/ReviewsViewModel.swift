//
//  ReviewsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import Foundation

class ReviewsViewModel: ObservableObject {
    @Published var reviewData: ReviewData?
    @Published var isLoading: Bool = true
    @Published var showAlert: Bool = true
    @Published var errorMessage: String?
    
    private var limit: Int = 20
    private var page: Int = 0
    
    deinit {
           print("ReviewsViewModel has been deallocated")
       }
    
    
    func callSupplierReview(supplierID: Int, isSupplier: Bool, compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            APIServices.shared.callSupplierReview(supplier_id: supplierID, isSupplier: isSupplier, limit: limit, page: page, success: { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.reviewData = response?.data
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
    
    func loadMoreItems() {
        print("loading more data.")
        Task {
            DispatchQueue.main.async {
                
//                self.reviews = self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews
            }
        }
    }
    
}
