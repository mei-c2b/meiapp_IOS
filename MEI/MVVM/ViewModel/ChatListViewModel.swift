//
//  ChatListViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import Foundation


class ChatListViewModel: ObservableObject {
    @Published var actualChats: [Chat] = []
    @Published var chats: [Chat] = []
    @Published var searchText: String = ""
    
 
    func fetchChats() {
        actualChats = [
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00"),
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00"),
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00"),
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00"),
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00"),
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00"),
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00"),
           Chat(id: "#544564564", image: "profile", chat_title: "Johny Mira", chat_message: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", creation_date: "15 Jun 24  |  10:00")
        ]
        chats = actualChats
    }
}
