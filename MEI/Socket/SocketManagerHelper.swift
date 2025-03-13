//
//  SocketManagerHelper.swift
//  MEI
//
//  Created by Visions  IOS on 28/10/24.

import SocketIO
import Combine
import Foundation

class SocketManagerHelper: ObservableObject {
    static let shared = SocketManagerHelper() //SocketManager()
    private var manager: SocketManager!
    private var socket: SocketIOClient!
    
    @Published var message: String = ""
    @Published var joinStatus: String = ""
    private var reconnectSocket: Bool = false
    @Published var isSocketConnected: Bool = false
    @Published var receivedMessages: NSDictionary = [:]  // Store received messages
    
    let headers: [String: String] = [
        "C2B_WS_Token": ServerURL.constantKey.socketHeader,
    ]
    
    private init() {
//        let url = URL(string: ServerURL.socketURL)! // Replace with your server URL
//        manager = SocketManager(socketURL: url, config: [.log(true), .compress,  .reconnectAttempts(5), .reconnectWait(3), .forceWebsockets(true), .extraHeaders(headers)])
//        
//   
//        socket = manager.defaultSocket
        
//        setupSocketEvents()
    }
    
    func initilize() {
        let url = URL(string: ServerURL.socketURL)! // Replace with your server URL
        manager = SocketManager(socketURL: url, config: [.log(true), .compress,  .reconnectAttempts(5), .reconnectWait(3), .forceWebsockets(true), .extraHeaders(headers)])
        
   
        socket = manager.defaultSocket
    }
    
    func connect() {
        initilize()
        reconnectSocket = true
        setupSocketEvents()
        socket.connect()
    }
    
    func disconnect() {
        print("manually disconnected the socket")
        reconnectSocket = false
        socket.disconnect()
        cleanupSocket()
    }
    
    private func setupSocketEvents() {
        
        
        socket.on(clientEvent: .error) { data, ack in
        
          print("data:", data)
//            socket.connect();
         
        };
        
        socket.on(clientEvent: .websocketUpgrade) { data, ack in
        
          print("data:", data)
//            socket.connect();
         
        };
        
        
        socket.on(clientEvent: .connect) { data, ack in
            print("Socket connected")
            DispatchQueue.main.async {
                self.isSocketConnected = true
                self.joinRoom()
            }
        }

        socket.on(clientEvent: .disconnect) { data, ack in
            print("Socket disconnected")
            DispatchQueue.main.async {
                self.isSocketConnected = false
            }
            if self.reconnectSocket {
                print("start Socket re connect")
//                self.connect()
                self.setupSocketEvents()
            }else{
                print("stop Socket re connect")
            }
        }
        
        //MARK: Listen for events
        
        // Handle join event
        socket.on("join") { [weak self] data, ack in
            guard let status = data[0] as? String else { return }
            DispatchQueue.main.async {
                self?.joinStatus = status
            }
            ack.with("Join response received")
        }
        
        // Handle send message event
        socket.on("send_message") { [weak self] data, ack in
            guard let message = data[0] as? String else { return }
            DispatchQueue.main.async {
                self?.message = message
            }
            ack.with("Send message received")
        }
        
        socket.on("new_message") { [weak self] data, ack in
            print("received new message")
            guard let messageData = data[0] as? NSDictionary else { return }
            print("received new message covert to dictionary")
            DispatchQueue.main.async {
                self?.receivedMessages = messageData
            }
            ack.with("New message received")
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
        
        socket.connect()
        
    }

    // Emit an event to join a room or channel
    func joinRoom() { //func joinRoom(roomName: String) {
        socket.emit("join", ["user_id": Prefs.shared.isUserID])
    }
    
    // Emit an event to send message
    func sendMessage(messageData: [String:Any]) { //func sendMessage(message: String) {
        print("socket status rawvalue: \(socket.status.rawValue)")
        print("socket status: \(socket.status == .connected)")
        socket.emit("send_message", messageData)
    }
    
    // Emit an event to receive new message
    func receivedMessage() {
        socket.emit("new_message")
    }
    
     //Method to clean up resources when disconnecting
    private func cleanupSocket() {
        // Remove specific listeners for each event
        socket.off("join")
        socket.off("send_message")
        socket.off("new_message")

        // If you have other events, you can remove them here as well:
        // socket.off("some_other_event")

        // Disconnect socket if it's still connected
        if socket.status == .connected {
            socket.disconnect()
        }

//        // Set the socket and manager to nil to remove the references
//        socket = nil
//        manager = nil
    }
    
}
