//
//  DisputeConversationViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 25/10/24.
//

import Foundation
import SwiftUI


class DisputeConversationViewModel: ObservableObject {
    @Published var chats: DisputeChatModel?
    @Published var searchText: String = ""
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false
    
    @Published var textMessage: String = ""
    @Published var attachDocument: UIImage = UIImage(systemName: "photo.on.rectangle.angled")!
    @Published var participantID: Int?
    @Published var showAlert: Bool = false
    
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
    
    
    
//    func fetchChats(compilation: @escaping (_ status: Bool)  -> Void) {
//        self.isLoading = true
//        guard let id = participantID else { return self.isLoading = false }
//        Task {
//            APIServices.shared.callChatApi(participantID: id) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = response?.message
//                    if response?.statusCode == 200 {
////                        self?.actualChats = response?.data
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
//    }
    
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
    
    func createMessageWithDocFile(file: URL, compilation: @escaping (_ status: Bool,_ fileUrl: String)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callChatUploadDocFile(uploadFile: file) { result in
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
    }
    
    
    
    func addNewMessage(messageData: NSDictionary) {
        guard let conversation_id = messageData["conversation_id"] as? Int else { return }
        guard let sender_id = messageData["sender_id"] as? Int else { return }
        let senderName = messageData["sender_name"] as? String ?? ""
        let participantsList = messageData["participants_list"] as? [Int] ?? []
        
        DispatchQueue.main.async {
            let body = messageData["body"] as? String ?? ""
            let attach_doc = messageData["attach_doc"] as? String ?? ""
//            let participants_list = messageData["participants_list"] as? [Int] ?? []
            let receivedDate = dateToString(Date(), formate: "yyyy-MM-dd'T'HH:mm:ss")
            
            print("updated list: \(participantsList), old list: \(self.chats?.participants ?? [])")
            
            print("before change participants: \(self.chats?.participants ?? [])")
            self.chats?.participants = participantsList
            print("after change participants: \(self.chats?.participants ?? [])")
            
            if self.chats?.messages.isEmpty == false {
                let id = self.chats!.messages.last!.id + 1
                let message_status = self.chats!.messages.last!.message_status
                let chat = Chat(attach_doc: attach_doc, body: body, conversation_id: conversation_id, created_at: receivedDate, id: id, message_status: message_status, sender_id: sender_id, sender_name: senderName)
                self.chats?.messages.append(chat)
            } else {
                let chat = Chat(attach_doc: attach_doc, body: body, conversation_id: conversation_id, created_at: receivedDate, id: -1, message_status: "", sender_id: sender_id, sender_name: senderName)
                self.chats?.messages.append(chat)
            }
        }
    }
    
    func addSendMessage(chat :Chat) {
        self.chats?.messages.append(chat)
    }
    
}
