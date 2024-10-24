//
//  ChatViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 24/10/24.
//

import Foundation

class ChatViewModel : ObservableObject {
    @Published var actualChats: [ChatModel] = []
    @Published var chats: [ChatModel] = []
    @Published var searchText: String = ""
    @Published var participantID: Int?
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    
    func fetchChats(compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        guard let id = participantID else { return self.isLoading = false }
        Task {
            APIServices.shared.callChatApi(participantID: id) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.actualChats = response?.data ?? []
                        self?.chats = response?.data ?? []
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
