//
//  SocketManager.swift
//  MEI
//
//  Created by Visions  IOS on 24/10/24.
//

import Foundation
import SocketIO

//class SocketManager: ObservableObject {
//    static let shared = SocketManager()
//    private var manager: SocketManager?
//    private var socket: SocketIOClient?
//
//    @Published var message: String = ""
//
//    private init() {
//        
//        let urlString = "http://yourserver.com"
////        if let socketURL = URL(string: urlString) {
////            print("Valid socketURL: \(socketURL)")
//        manager = SocketManager(socketURL: socketURL, config: ConfigSettable(message))
////            manager = SocketManager(socketURL: socketURL, config: [.log(true), .compress])
////            Argument passed to call that takes no arguments
////        } else {
////            print("Invalid socketURL: \(urlString)")
////        }
//        let manager = SocketManager
//        let socket = manager.defaultSocket
////        manager = SocketManager(socketURL: URL(string: "http://yourserver.com")!, config: SocketIOClientConfiguration(arrayLiteral: .log(true)))
//        socket = manager?.defaultSocket
//        setupSocket()
////        manager = SocketManager(socketURL: URL(string: "http://yourserver.com")!, config: [.log(true), .compress])
//    
//    }
//
//    private func setupSocket() {
//        socket?.on(clientEvent: .connect) {data, ack in
//            print("Socket connected")
//        }
//        
//        socket?.on("message") { data, ack in
//            if let message = data[0] as? String {
//                DispatchQueue.main.async {
//                    self.message = message
//                }
//            }
//        }
//        
//        socket?.on(clientEvent: .disconnect) {data, ack in
//            print("Socket disconnected")
//        }
//    }
//
//    func connect() {
//        socket?.connect()
//    }
//
//    func disconnect() {
//        socket?.disconnect()
//    }
//
//    func sendMessage(_ message: String) {
//        socket?.emit("message", message)
//    }
//}


import SwiftUI

//struct ContentdswView: View {
//    @ObservedObject var socketManager = SocketManager.shared
//    @State private var messageInput: String = ""
//
//    var body: some View {
//        VStack {
//            Text("Received Message: \(socketManager.message)")
//                .padding()
//
//            TextField("Enter message", text: $messageInput)
//                .textFieldStyle(RoundedBorderTextFieldStyle())
//                .padding()
//
//            Button("Send Message") {
//                socketManager.sendMessage(messageInput)
//                messageInput = ""
//            }
//            .padding()
//        }
//        .onAppear {
//            socketManager.connect()
//        }
//        .onDisappear {
//            socketManager.disconnect()
//        }
//    }
//}

