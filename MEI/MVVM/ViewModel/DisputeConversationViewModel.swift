//
//  DisputeConversationViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/10/24.
//

import Foundation


class DisputeConversationViewModel: ObservableObject {
    @Published var chats: DisputeChatModel?
    @Published var searchText: String = ""
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    
    func fetchChats(disputeID: Int, compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callChatsBookingDisputeApi(disputeID: disputeID) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.chats = response?.data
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
