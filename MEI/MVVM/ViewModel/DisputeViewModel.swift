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
    
    func fetchDisputies(compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callGetDisputedBookingsApi() { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.disputies = response?.data ?? []
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                }
                compilation(false)
            }
        }
    }
    
}
