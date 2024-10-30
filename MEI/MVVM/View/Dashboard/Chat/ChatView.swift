//
//  ChatView.swift
//  MEI
//
//  Created by Visions  IOS on 31/07/24.
//

import SwiftUI

struct ChatView: View {
    @ObservedObject var socketManager = SocketManagerHelper.shared
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = ChatViewModel()
    @State var geometrySize: CGSize = CGSizeZero
    @State var listSize: CGSize = CGSizeZero
    @State var scrollViewProxy: ScrollViewProxy?
    @State private var scrollToBottom: Bool = false
    @State var demoData: [String] = []
    private let endId: String = "3456"
    @Binding var participant: ChatList?
    
    @State private var showPhotoPickerOption = false
    @State private var showPhotoLibrary = false
    @State private var showCamera = false
//    @FocusState private var isMessageFocused: Bool
    @FocusState private var focusedField: Field?
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                chatHeader
                if participant == nil {
                    Spacer()
                }  else {
                    chatList
                    chatBottomView
                }
            }
            .navigationBarHidden(true)
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        .onAppear {
            socketManager.connect()
            socketManager.joinRoom()
        }
        .onChange(of: socketManager.receivedMessages, perform: { messageData in
            viewModel.addNewMessage(messageData: messageData)
        })
        .onDisappear {
            socketManager.disconnect()
        }
        
    }
    
    var chatHeader: some View {
        VStack {
            HStack(spacing: 0) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .renderingMode(.template)
                        .tint(MeiColor.black)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                }
                .frame(width: 20)
                Spacer()
                Text(participant?.user_name ?? "")
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                Spacer()
                if let url: URL = URL(string: ServerURL.imageUrl+(participant?.profile_img ?? "")) {
                    AsyncImage(url: url) { phase in
                    switch phase {
                    case .failure:
                        Image(.placeholderProfile)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    default:
                        ProgressView()
                    }
                }
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
            } else {
                Image(.placeholderProfile)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
            }
                
            }
            .frame(height: 60)
            .padding(.horizontal,20)
        }
    }
    
    var chatList: some View {
        ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                         Spacer()
            //        LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array((viewModel.chats?.messages ?? []).enumerated()), id: \.offset) { index, chat in
                            self.chat(index, chat, isUser: chat.sender_id == Prefs.shared.isUserID)
                        }
                        Spacer()
                        .id(endId)
                    }
                    .rotationEffect(Angle(degrees: 180))
                }
                .rotationEffect(Angle(degrees: 180))
                .onAppear {
                    // Scroll to the end on appear
                    scrollViewProxy = proxy
                    viewModel.participantID = participant?.user_id
                    viewModel.fetchChats { status in }
                }
        }
    }
    
    func chat(_ index: Int,_ chat: Chat, isUser:Bool) -> some View {
        HStack(spacing: 0) {
            if isUser {Spacer()}
            VStack(alignment: isUser ? .trailing : .leading, spacing: 14) {
                if !chat.attach_doc.isEmpty {
                    let side = (((UIScreen.main.bounds.width-40)*65)/100) - 48
                    if let url: URL = URL(string: (ServerURL.imageUrl+chat.attach_doc).addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .failure:
                                Image(systemName: "photo.on.rectangle.angled")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            default:
                                ProgressView()
                            }
                        }
                        .frame(width: side,height: side)
                        .cornerRadius(7)
                    } else {
                        Image(systemName: "photo.on.rectangle.angled")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: side,height: side)
                            .cornerRadius(7)
                    }
                }
                if !chat.body.isEmpty {
                    Text(chat.body)
                        .font(MeiFontMontserrat.medium(size: 14))
                        .foregroundColor(MeiColor.black)
                }
                Text(chat.created_at.formattedChatDate)
                    .font(MeiFontMontserrat.medium(size: 12))
                    .foregroundColor(MeiColor.gray)
            }
            .padding(.vertical, 14.0)
            .padding(.horizontal, 14.0)
            .background(isUser ? MeiColor.lightPink2 : MeiColor.lightGray)
            .cornerRadius(7)
            if isUser == false {Spacer()}
        }
        .padding(.leading, isUser ? (((UIScreen.main.bounds.width-40)*35)/100) + 20 : 20)
        .padding(.trailing, !isUser ? (((UIScreen.main.bounds.width-40)*35)/100) + 20 : 20)
        .id(index)
        .onAppear{
            print("index: ",index)
        }
    }
    
    var chatBottomView: some View {
        VStack {
            HStack {
                TextField(LocalizedText.type_your_message_here___.localized(), text: $viewModel.textMessage, onEditingChanged: { (editingChanged) in
                })
                .focused($focusedField, equals: .messageField)
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
                .padding(.horizontal,15)
                Button(action: { actionAttachmentButton() }) {
                    Image(.iconAttachment)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20, height: 20)
                }
                .padding(.trailing,13)
                .sheet(isPresented: $showPhotoLibrary) {
                    ImagePicker(sourceType: .photoLibrary, selectedImage: self.$viewModel.attachDocument)
                }
                .sheet(isPresented: $showCamera) {
                    ImagePicker(sourceType: .camera, selectedImage: self.$viewModel.attachDocument)
                }
                .alert("MEI App", isPresented: $showPhotoPickerOption) {
                    Button("Photo Library", role: .destructive) {
                        self.showPhotoLibrary = true
                    }
                    Button("Camera", role: .destructive) {
                        if Utility().isCameraAvailable() == true {
                            self.showCamera = true
                        } else {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                self.viewModel.errorMessage = "Camera is not available."
                                self.viewModel.showAlert = true
                            }
                        }
                    }
                    Button(LocalizedText.cancel.localized(), role: .cancel) {}
                } message: {
                    Text("Choose Photo By")
                }
                Button(action: { actionSendMessageButton() }) {
                    Image(.iconSend)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 18, height: 18)
                }
                .frame(width: 38, height: 38)
                .background(MeiColor.red)
                .cornerRadius(7)
                .padding(.trailing,5)
            }
            .frame(height: 48)
            .overlay {
                RoundedRectangle(cornerRadius: 7)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
            }
        }
        .padding(.all, 20)
        .onChange(of: viewModel.attachDocument) { image in
            focusedField = nil
            viewModel.createMessageWithFile(file: image) { status, fileUrl  in
                if status {
                    if fileUrl.isEmpty == false {
                        sendMessageWithSocket(message: viewModel.textMessage, fileURL: fileUrl)
                    }
                }
            }
        }
    }
    //MARK: Function
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("chat: action back")
        self.dismiss()
    }
    
    func actionAttachmentButton() {
        debugPrint("chat: action attachment")
        focusedField = nil
        showPhotoPickerOption.toggle()
    }
    
    func actionSendMessageButton() {
        debugPrint("chat: action send message")
        self.scrollToBottom = true
        withAnimation {
            scrollViewProxy?.scrollTo(endId)
        }
        if viewModel.textMessage.isEmpty == false {
            sendMessageWithSocket(message: viewModel.textMessage, fileURL: "")
        }
    }
    
    func sendMessageWithSocket(message: String, fileURL: String) {
        if socketManager.isSocketConnected {
            if let chat = viewModel.chats {
                let messageData: [String:Any] = [
                    "sender_id" : chat.sender_id,
                    "booking_id" : chat.booking_id,
                    "conversation_id" : chat.conversation_id,
                    "participants_list" : chat.participants,
                    "attach_doc" : fileURL,//attach_doc
                    "body" : message
                ]
                debugPrint("sendMessage: ",messageData)
                socketManager.sendMessage(messageData: messageData)
                viewModel.addSendMessage(chat: Chat(attach_doc: "", body: message, conversation_id: chat.conversation_id, created_at: dateToString(Date(), formate: "yyyy-MM-dd'T'HH:mm:ss"), id: -1, message_status: "", sender_id: chat.sender_id))
                viewModel.textMessage = ""
            }
        }
    }
}
//
//#Preview {
//    ChatView(participant: .constant(ChatList(conversation_id: -1, status: "", created_at: "", user_name: "", profile_img: "", user_id: -1, last_message: nil)))
//}
