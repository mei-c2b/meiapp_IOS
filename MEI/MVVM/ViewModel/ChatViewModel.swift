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
    func createMessageWithFile(file: UIImage, compilation: @escaping (_ status: Bool,_ fileUrl: String)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callChatUploadFile(uploadFile: file) { result in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = result?.message
                    compilation((result?.statusCode == 200),result?.data?.path ?? "")
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                }
                compilation(false,"")
            }
        }

//        Task {
//            APIServices.shared.callChatUploadFile(uploadFile: file) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = response?.message
//                    if response?.statusCode == 200 {
//                        self?.actualChats = response?.data
//                        self?.chats = response?.data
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
    
    
    
    func addNewMessage(messageData: NSDictionary) {
        guard let conversation_id = messageData["conversation_id"] as? Int else { return }
        guard let sender_id = messageData["sender_id"] as? Int else { return }
        DispatchQueue.main.async {
            let body = messageData["body"] as? String ?? ""
            let attach_doc = messageData["attach_doc"] as? String ?? ""
            let participants_list = messageData["participants_list"] as? [Int] ?? []
            let receivedDate = dateToString(Date(), formate: "yyyy-MM-dd'T'HH:mm:ss")
            if self.chats?.messages.isEmpty == false {
                let id = self.chats!.messages.last!.id + 1
                let message_status = self.chats!.messages.last!.message_status
                let chat = Chat(attach_doc: attach_doc, body: body, conversation_id: conversation_id, created_at: receivedDate, id: id, message_status: message_status, sender_id: sender_id)
                self.chats?.messages.append(chat)
            } else {
                let chat = Chat(attach_doc: attach_doc, body: body, conversation_id: conversation_id, created_at: receivedDate, id: -1, message_status: "", sender_id: sender_id)
                self.chats?.messages.append(chat)
            }
        }
    }
    
    func addSendMessage(chat :Chat) {
        self.chats?.messages.append(chat)
    }
    
}
