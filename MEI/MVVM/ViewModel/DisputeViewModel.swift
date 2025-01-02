//
//  DisputeViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/10/24.
//

import Foundation

class DisputeViewModel: ObservableObject {
    @Published var disputies: [DisputeChatList] = []
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    private var limit: Int = 10
    private var page: Int = 0
    private var total : Int = 0
    private var loadMoreData : Bool = false
    
    func fetchDisputies(compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
          limit = 10
          page = 0
          total = 0
        Task {
            APIServices.shared.callGetDisputedBookingsApi(limit: limit) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.disputies = response?.data ?? []
                        if response?.total != nil {
                            self?.total =  (response?.total!)!
                        }
                    } else {
                        self?.disputies.removeAll()
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.disputies.removeAll()
                    self?.isLoading = false
                    self?.errorMessage = error
                }
                compilation(false)
            }
        }
    }
    
    func loadMoreDispute() {
        if loadMoreData {
            print("load more data already in progress")
        } else {
            if disputies.count < total {
                page += 1
                self.isLoading = true
                self.loadMoreData = true
                Task {
                    APIServices.shared.callGetDisputedBookingsApi(limit: limit) { response in
                        DispatchQueue.main.async { [weak self] in
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = response?.message
                            if response?.statusCode == 200 {
                                self?.disputies += response?.data ?? []
                            } else {
                                self?.page -= 1
                            }
                        }
                        
                    } failure: { error in
                        DispatchQueue.main.async { [weak self] in
                            self?.page -= 1
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = error
                        }
                        
                    }
                }
            } else {
                print("already reached to end.")
            }
        }
    }
    
}
