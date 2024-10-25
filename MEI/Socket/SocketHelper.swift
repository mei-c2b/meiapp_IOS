//
//  SocketHelper.swift
//  MEI
//
//  Created by Visions  IOS on 24/10/24.
//

import Foundation
import SocketIO

class SocketHelper: ObservableObject {

    static let shared = SocketHelper()
    var socket: SocketIOClient!

    let manager = SocketManager(socketURL: URL(string: ServerURL.socketURL)!, config: [.log(true), .compress])

    private init() {
        socket = manager.defaultSocket
    }

    func connectSocket(completion: @escaping(Bool) -> () ) {
        disconnectSocket()
        socket.on(clientEvent: .connect) {[weak self] (data, ack) in
            print("socket connected")
            self?.socket.removeAllHandlers()
            completion(true)
        }
        socket.connect()
    }

    func disconnectSocket() {
        socket.removeAllHandlers()
        socket.disconnect()
        print("socket Disconnected")
    }

    func checkConnection() -> Bool {
        if socket.manager?.status == .connected {
            return true
        }
        return false

    }
    
    
    

    enum Events {

        case sendMessage
        case newMessage

        var emitterName: String {
            switch self {
            case .sendMessage:
                return "send_message"
            default:
                return ""
            }
        }

        var listnerName: String {
            switch self {
            case .newMessage:
                return "new_message"
            default:
                return ""
            }
        }

        func emit(params: [String : Any]) {
            SocketHelper.shared.socket.emit(emitterName, params)
        }
        
        func alllisten() {
            SocketHelper.shared.socket.onAny { event in
                print("all listen")
            }
        }

        func listen(completion: @escaping (Any) -> Void) {
            SocketHelper.shared.socket.on(listnerName) { (response, emitter) in
                completion(response)
            }
        }

        func off() {
            SocketHelper.shared.socket.off(listnerName)
        }
        
        
//        val messageData = JSONObject()
//        val participants = JSONArray(listOf(participant_id))
//        messageData.put("sender_id", SharedPreferenceHelper.getint(Constants.userId))  // userId
//        messageData.put("booking_id", bookinId)
//        messageData.put("conversation_id", conversation_id)  // send from chat history detail api
//        messageData.put("participants_list", participants)  // supplierId
//        messageData.put("attach_doc", attach_doc)
//        messageData.put("body", message)
//        Log.e("TAG", "sendMessage: "+messageData)
//        mSocket.emit("send_message", messageData)
//        Receive
//        mSocket.on("new_message", onNewMessage)
    }
}
