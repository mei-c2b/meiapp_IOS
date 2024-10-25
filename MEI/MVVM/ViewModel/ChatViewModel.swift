//
//  ChatViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 24/10/24.
//

import Foundation
import SwiftUI

class ChatViewModel : ObservableObject {
    @Published var actualChats: ChatModel?
    @Published var chats: ChatModel?
    @Published var textMessage: String = ""
    @Published var attachDocument: UIImage = UIImage(systemName: "photo.on.rectangle.angled")!
    @Published var searchText: String = ""
    @Published var participantID: Int?
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    
    func fetchChats(compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        guard let id = participantID else { return self.isLoading = false }
        Task {
            APIServices.shared.callChatApi(participantID: id) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.actualChats = response?.data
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
    
    func createMessage(compilation: @escaping (_ status: Bool)  -> Void) {
        //        val messageData = JSONObject()
        //        val participants = JSONArray(listOf(participant_id))
        //        messageData.put("sender_id", SharedPreferenceHelper.getint(Constants.userId))  // userId
        //        messageData.put("booking_id", bookinId)
        //        messageData.put("conversation_id", conversation_id)  // send from chat history detail api
        //        messageData.put("participants_list", participants)  // supplierId
        //        messageData.put("attach_doc", attach_doc)
        //        messageData.put("body", message)
        
        
        guard let chats = chats else { return self.isLoading = false }
        var createMessage: [String:Any] = [:]
        createMessage["sender_id"] = chats.sender_id
        createMessage["booking_id"] = chats.booking_id
        createMessage["conversation_id"] = chats.conversation_id
        createMessage["participants_list"] = chats.participants
        createMessage["attach_doc"] = ""
        createMessage["body"] = textMessage
        
        
//        SocketHelper.shared
//        self.isLoading = true
//        guard let id = chats?.conversation_id else { return self.isLoading = false }
//        let request = CreateSendMessageRequest(conversation_id: id, body: textMessage, attach_doc: "")
//        Task {
//            APIServices.shared.callSendMessageApi(request: request) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = response?.message
//                    if response?.statusCode == 200 {
//                       
//                    }
//                }
//                compilation(response?.statusCode == 200)
//            } failure: { error in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = error
//                }
//                compilation(false)
//            }
//        }
    }
    
    
}
