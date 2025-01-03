//
//  ChatListViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation


class ChatListViewModel: ObservableObject {
    @Published var actualChats: [ChatList] = []
    @Published var chats: [ChatList] = []
    @Published var searchText: String = ""
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var selectedChat: ChatList?
    
    func fetchChats(compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callChatApi(searchKeyword: searchText) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.actualChats = response?.data ?? []
                        self?.chats = response?.data ?? []
                    } else {
                        self?.showAlert = true
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.showAlert = true
                    self?.errorMessage = error
                    compilation(false)
                }
            }
        }
    }
    
}
