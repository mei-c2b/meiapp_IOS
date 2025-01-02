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
    
    private var limit: Int = 10
    private var page: Int = 0
    private var total : Int = 0
    private var loadMoreData : Bool = false
    
    deinit {
           print("ReviewsViewModel has been deallocated")
       }
    
    func callSupplierReview(supplierID: Int, isSupplier: Bool, compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            page = 0
            APIServices.shared.callSupplierReview(supplier_id: supplierID, isSupplier: isSupplier, limit: limit, page: page, success: { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.reviewData = response?.data
                        if response?.total != nil {
                            self?.total = (response?.total!)!
                        }
                    } else {
                        self?.reviewData?.reviews?.removeAll()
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
    
    func loadMoreSupplierReview(supplierID: Int, isSupplier: Bool, compilation: @escaping (_ status: Bool) -> Void) {
        if loadMoreData {
            print("load more data already in progress")
        } else {
            if (reviewData?.reviews?.count ?? 0) < total {
                Task {
                    isLoading = true
                    loadMoreData = true
                    page += 1
                    APIServices.shared.callSupplierReview(supplier_id: supplierID, isSupplier: isSupplier, limit: limit, page: page, success: { response in
                        DispatchQueue.main.async { [weak self] in
                            self?.page -= 1
                            self?.isLoading = false
                            self?.errorMessage = response?.message
                            if response?.statusCode == 200 {
                                if response?.data?.reviews != nil {
                                    self?.reviewData?.reviews! += response!.data!.reviews!
                                } else {
                                    self?.page -= 1
                                }
                            }
                            self?.showAlert = !(response?.statusCode == 200)
                        }
                        compilation(response?.statusCode == 200)
                    }, failure: { error in
                        DispatchQueue.main.async { [weak self] in
                            self?.page -= 1
                            self?.isLoading = false
                            self?.errorMessage = error
                            self?.showAlert = true
                        }
                        compilation(false)
                    })
                }
            } else {
                print("already reached to end.")
            }
        }
    }
    
}
