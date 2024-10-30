//
//  SocketManagerHelper.swift
//  MEI
//
//  Created by Visions  IOS on 28/10/24.
//

import SocketIO
import Combine
import Foundation

class SocketManagerHelper: ObservableObject {
    static let shared = SocketManagerHelper() //SocketManager()
    private var manager: SocketManager!
    private var socket: SocketIOClient!
    
    @Published var message: String = ""
    @Published var joinStatus: String = ""
    @Published var isSocketConnected: Bool = false
    @Published var receivedMessages: NSDictionary = [:]  // Store received messages
    
    private init() {
        let url = URL(string: ServerURL.socketURL)! // Replace with your server URL
        manager = SocketManager(socketURL: url, config: [.log(true), .compress])
        socket = manager.defaultSocket
        
        setupSocketEvents()
    }
    
    func connect() {
        socket.connect()
    }
    
    func disconnect() {
        socket.disconnect()
    }
    
    private func setupSocketEvents() {
        socket.on(clientEvent: .connect) { data, ack in
            print("Socket connected")
            DispatchQueue.main.async {
                self.isSocketConnected = true
            }
        }

        socket.on(clientEvent: .disconnect) { data, ack in
            print("Socket disconnected")
            DispatchQueue.main.async {
                self.isSocketConnected = false
            }
        }
        
        //MARK: Listen for events
        
//        // Handle join event
//        socket.on("join") { [weak self] data, ack in
//            guard let status = data[0] as? String else { return }
//            DispatchQueue.main.async {
//                self?.joinStatus = status
//            }
//            ack.with("Join response received")
//        }
        
        // Handle send message event
        socket.on("send_message") { [weak self] data, ack in
            guard let message = data[0] as? String else { return }
            DispatchQueue.main.async {
                self?.message = message
            }
            ack.with("Send message received")
        }
        
//        // Handle new messages event
//        socket.onAny { event in
//            print("Got event: \(event.event), with items: \(String(describing: event.items))")
//            print("event: \(event.event)")
//            print("event name: \(event.description)")
//            print("event items: \(event.items)")
//            if (event.items?.count ?? 0) > 2 {
//                debugPrint("checkout events")
//            }
//        }
//        
//        socket.onAny({ data in
//          // triggered when the event is received
//            print("triggered when the event is received \(data)")
//            
//        });
        
        
        socket.on("new_message") { [weak self] data, ack in
            guard let messageData = data[0] as? NSDictionary else { return }
            DispatchQueue.main.async {
                self?.receivedMessages = messageData
            }
            ack.with("New message received")
        }
        
        socket.connect()
        
    }

    // Emit an event to join a room or channel
    func joinRoom() { //func joinRoom(roomName: String) {
        socket.emit("join", ["user_id": Prefs.shared.isUserID])
    }
    
    // Emit an event to send message
    func sendMessage(messageData: [String:Any]) { //func sendMessage(message: String) {
        socket.emit("send_message", messageData)
    }
    
//    // Emit an event to receive new message
//    func receivedMessage() {
//        socket.emit("new_message")
//    }
    
}

