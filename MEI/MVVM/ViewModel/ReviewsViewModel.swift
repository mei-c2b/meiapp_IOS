//
//  ReviewsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import Foundation

class ReviewsViewModel: ObservableObject {
    @Published var reviews: [Review] = []
    @Published var isLoading: Bool = true
    @Published var showAlert: Bool = true
    @Published var errorMessage: String?
    
    private var limit: Int = 20
    private var page: Int = 0
    
    func callSupplierReview(isSupplier: Bool, compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            APIServices.shared.callSupplierReview(isSupplier: isSupplier, limit: limit, page: page, success: { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self.reviews = response?.data ?? []
                        self.reviews = self.reviews + self.reviews + self.reviews + self.reviews + self.reviews
                    }
                    self.showAlert = !(response?.statusCode == 200)
                    compilation(response?.statusCode == 200)
                }
            }, failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                    self.showAlert = true
                    compilation(false)
                }
            })
        }
    }
    
    func loadMoreItems() {
        print("loading more data.")
        Task {
            DispatchQueue.main.async {
                
                self.reviews = self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews + self.reviews
            }
        }
    }
    
}
