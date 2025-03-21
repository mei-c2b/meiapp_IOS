//
//  DisputeConversationView.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI
import UniformTypeIdentifiers

struct DisputeConversationView: View {
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = DisputeConversationViewModel()
//    @State var textMessage: String = ""
    @State var scrollViewProxy: ScrollViewProxy?
    @State private var scrollToBottom: Bool = false
    @State var demoData: [String] = []
    private let endId: String = "3456"
    @Binding var dispute: DisputeChatList?
    
    @ObservedObject var socketManager = SocketManagerHelper.shared
    
    @FocusState private var focusedField: Field?
    
    @State private var showPhotoPickerOption = false
    @State private var showPhotoLibrary = false
    @State private var showCamera = false
    
    
    @StateObject private var downloadManager = DownloadManager()
    @State var fileName: String = "Document"
    var destinationURL: URL {
        // Save the file in the Documents directory
        let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDirectory.appendingPathComponent(fileName)
    }
    @State var fileNameIndex: Int? = nil
    
    //select document
    @State private var selectedFileURL: URL?
    @State private var showDocumentPicker = false
    
    @State var isloaded: Bool = false
    
    @StateObject private var cameraManager = CameraManager()
    
    //MARK: View
    var body: some View {
        ZStack {
            VStack(spacing:0) {
                disputeConversationHeader
                disputeConversationInfomation
                disputeConversationSubHeader
                disputeConversationList
                if dispute?.dispute_status == "0" {
                    disputeConversationBottomView
                }
            }
            
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())){
                     if viewModel.errorMessage == LocalizedText.go_to_settings_and_allow_the_required_permissions.localized() {
                       cameraManager.openAppSettings()
                     }
                })
            }
            .task {
                if let id = dispute?.id {
                    viewModel.fetchChats(disputeID: id) { status in }
                }
            }
            .onAppear {
                if isloaded == false {
                    socketManager.connect()
                    socketManager.joinRoom()
                    isloaded = true
                }
            }
            .onChange(of: socketManager.receivedMessages, perform: { messageData in
                print("conver the message to model data")
                viewModel.addNewMessage(messageData: messageData)
            })
            .onDisappear {
//                socketManager.disconnect()
            }
            .navigationBarHidden(true)
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var disputeConversationHeader: some View {
        VStack(spacing:0) {
            HStack(spacing:0) {
                Button(action: { actionBackButton() }) {
                    Image(.iconBack)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6,height: 11)
                }
                .frame(width: 20,height: 20)
                Text(LocalizedText.dispute.localized())
                    .font(MeiFontMontserrat.bold(size: 16.0))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
                Spacer().frame(width: 20)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: 60)
    }
    
    var disputeConversationInfomation: some View {
        VStack(alignment:.leading,spacing:10) {
            HStack {
                Spacer()
                Text(dispute?.dispute_status == "0" ? LocalizedText.open.localized() :  LocalizedText.close.localized())
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundColor(dispute?.dispute_status == "0" ? MeiColor.yellow : MeiColor.green)
                    .lineLimit(1)
            }
            HStack {
                Text(LocalizedText.order_number_colon.localized())
                    .font(MeiFontMontserrat.bold(size: 13.0))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                    .padding(.bottom,10)
                Spacer()
                Text(dispute?.order_number ?? "")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundColor(MeiColor.gray)
                    .lineLimit(1)
            }
            Text(LocalizedText.reason.localized())
                .font(MeiFontMontserrat.bold(size: 13.0))
                .foregroundColor(MeiColor.black)
                .lineLimit(1)
            Text(dispute?.dispute_reason ?? "")
                .font(MeiFontMontserrat.medium(size: 13.0))
                .foregroundColor(MeiColor.gray)
        }
        .padding(.horizontal,20)
        .padding(.top,10)
    }
    var disputeConversationSubHeader: some View {
        ZStack {
            Divider()
                .frame(height: 1)
                .background(MeiColor.lightGray)
            HStack {
                Text(LocalizedText.conversation.localized())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
            }
            .background(MeiColor.white)
        }
        .frame(height: 22)
        .padding(.all,20)
    }
    
    var disputeConversationList: some View {
        ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                         Spacer()
            //        LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
//                        ForEach(Array(demoData.enumerated()), id: \.offset) { index, chat in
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
                }
        }
    }
    
    func chat(_ index: Int,_ chat: Chat, isUser:Bool) -> some View {
        HStack(alignment: .top, spacing: 0) {
            if isUser {Spacer()}
            if isUser == false {
                Circle().fill(MeiColor.lightGray3).frame(width: 22, height: 22).overlay(content: { Text("\(chat.sender_name.first ?? "-")").font(MeiFontMontserrat.semiBold(size: 10)).foregroundColor(MeiColor.black) }).padding(.trailing,2.0).padding(.leading,10.0)
                Image("Vector 14")//"leftchattail")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 10, height: 9)
                    .frame(alignment: .trailing)
            }
            
            if !chat.attach_doc.isEmpty {
                let side = (((UIScreen.main.bounds.width-40)*65)/100) - 48
                VStack(alignment: isUser ? .trailing : .leading, spacing: 10.0) {
                        if let url: URL = URL(string: (ServerURL.imageUrl+chat.attach_doc).addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") {
                            AsyncImage(url: url) { phase in
                                switch phase {
                                case .failure:
                                    if chat.attach_doc.contains(".png") || chat.attach_doc.contains(".jpeg") || chat.attach_doc.contains(".jpg") {
//                                        Image(systemName: "photo.on.rectangle.angled")
                                        Image("chat_image_placeholder")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .padding(20.0)
                                    } else {
//                                        Image(systemName: "doc.fill")
                                        Image("chat_doc_placeholder")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .padding(20.0)
                                    }
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFit()
                                        .aspectRatio(contentMode: .fill)
                                default:
                                    ProgressView()
                                }
                            }
                            .frame(width: side,height: side)
                            .background(.white)
                            .cornerRadius(7)
                        } else {
                            if chat.attach_doc.contains(".png") || chat.attach_doc.contains(".jpeg") || chat.attach_doc.contains(".jpg") {
//                                Image(systemName: "photo.on.rectangle.angled")
                                Image("chat_image_placeholder")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: side,height: side)
                                    .background(.white)
                                    .cornerRadius(7)
                                    .padding(20.0)
                            } else {
//                                Image(systemName: "doc.fill")
                                Image("chat_doc_placeholder")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: side,height: side)
                                    .background(.white)
                                    .cornerRadius(7)
                                    .padding(20.0)
                            }
                        }
                    
                  
                    HStack {
//                        if isUser { Spacer() }
                        if !chat.attach_doc.isEmpty {
                            Button {
                                actionDownloadIconButton(index, chat, isUser: isUser)
                            } label: {
                                Image("download_arrow")
                                    .renderingMode(.template)
                                    .resizable()
                                    .scaledToFit()
                                    .aspectRatio(contentMode: .fit)
                                    .tint(MeiColor.red)
                                    .frame(width: 17, height: 17)
                            }
                            .disabled(fileNameIndex == index ? downloadManager.isDownloading : false)
//                            if fileNameIndex == index {
//                                if downloadManager.isDownloading {
//                                    Text("downloading ..")
//                                    Spacer()
//                                } else if downloadManager.downloadComplete {
//                                    Text("complete download")
//                                    Spacer()
//                                    //                                    .onAppear {
//                                    //                                        // Schedule a notification 1 seconds after pressing the button
//                                    //                                        NotificationManager.shared.scheduleNotification(in: 1, title: fileName, body: "File downloaded successfully!", userInfo: ["url":destinationURL, "file": fileName, "status": true, "notification_type": "download_file"])
//                                    //                                    }
//                                    //                            } else if downloadManager.errorMessage != nil {
//                                    //                                Text("start download")
//                                    //                                    .onAppear{
//                                    //                                        // Schedule a notification 1 seconds after pressing the button
//                                    //                                        NotificationManager.shared.scheduleNotification(in: 1, title: fileName, body: "File downloading failed!", userInfo: ["url":destinationURL, "file": fileName, "status": false, "notification_type": "download_file"])
//                                    //                                        if fileNameIndex == index {
//                                    //                                            fileNameIndex = nil
//                                    //                                        }
//                                    //                                    }
//                                    //                                Spacer()
//                                } else {
//                                    Text("start download")
//                                        .onAppear{
//                                            if fileNameIndex == index {
//                                                fileNameIndex = nil
//                                            }
//                                        }
//
//                                }
//                            }
                        }
                        
                        //                        .lineLimit(1)
                        
                        //                    if !isUser { Spacer() }
                        Text(chat.created_at.formattedChatDate)
                            .font(MeiFontMontserrat.medium(size: 12))
                            .foregroundColor(MeiColor.gray)
                            .frame(alignment: isUser ? .trailing : .leading)
                        //                    if !isUser { Spacer() }
                    }
                    //                .frame(width: 100)
                    //                .background(.green)
                    //                Text(chat.created_at.formattedChatDate)
                    //                    .font(MeiFontMontserrat.medium(size: 12))
                    //                    .foregroundColor(MeiColor.gray)
                    //                    .frame(alignment: .trailing)
                    //                    .background(.green)
                    if isUser == false {
                        Text("\(LocalizedText.by_colon.localized()) \(chat.sender_name)")
                            .font(MeiFontMontserrat.medium(size: 8))
                            .foregroundColor(MeiColor.gray)
                    }
                    
                }
                .frame(width: side)
//                .padding(.vertical, 14.0)
//                .padding(.horizontal, 14.0)
                .padding(.all, 6.0)
                .background(isUser ? MeiColor.lightPink3 : MeiColor.lightGray3)
                .cornerRadius(7, corners: isUser ? [.bottomLeft, .bottomRight, .topLeft] : [.bottomLeft, .bottomRight, .topRight])
            } else {
                
                VStack(alignment: isUser ? .trailing : .leading, spacing: 14) {
                    if !chat.attach_doc.isEmpty {
                        let side = (((UIScreen.main.bounds.width-40)*65)/100) - 48
                        if let url: URL = URL(string: (ServerURL.imageUrl+chat.attach_doc).addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") {
                            AsyncImage(url: url) { phase in
                                switch phase {
                                case .failure:
                                    if chat.attach_doc.contains(".png") || chat.attach_doc.contains(".jpeg") || chat.attach_doc.contains(".jpg") {
//                                        Image(systemName: "photo.on.rectangle.angled")
                                        Image("chat_image_placeholder")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .padding(20.0)
                                    } else {
//                                        Image(systemName: "doc.fill")
                                        Image("chat_doc_placeholder")
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .padding(20.0)
                                    }
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFit()
                                        .aspectRatio(contentMode: .fill)
                                default:
                                    ProgressView()
                                }
                            }
                            .frame(width: side,height: side)
                            .background(.white)
                            .cornerRadius(7)
                        } else {
                            if chat.attach_doc.contains(".png") || chat.attach_doc.contains(".jpeg") || chat.attach_doc.contains(".jpg") {
//                                Image(systemName: "photo.on.rectangle.angled")
                                Image("chat_image_placeholder")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: side,height: side)
                                    .background(.white)
                                    .cornerRadius(7)
                                    .padding(20.0)
                            } else {
//                                Image(systemName: "doc.fill")
                                Image("chat_doc_placeholder")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: side,height: side)
                                    .background(.white)
                                    .cornerRadius(7)
                                    .padding(20.0)
                            }
                        }
                    }
                    if !chat.body.isEmpty {
                        Text(chat.body)
                            .font(MeiFontMontserrat.medium(size: 14))
                            .foregroundColor(MeiColor.black)
                    }
                    HStack {
                        //                    if isUser { Spacer() }
                        if !chat.attach_doc.isEmpty {
                            Button {
                                actionDownloadIconButton(index, chat, isUser: isUser)
                            } label: {
                                Image("download_arrow")
                                    .renderingMode(.template)
                                    .resizable()
                                    .scaledToFit()
                                    .aspectRatio(contentMode: .fit)
                                    .tint(MeiColor.red)
                                    .frame(width: 17, height: 17)
                            }
                            .disabled(fileNameIndex == index ? downloadManager.isDownloading : false)
//                            if fileNameIndex == index {
//                                if downloadManager.isDownloading {
//                                    Text("downloading ..")
//                                    Spacer()
//                                } else if downloadManager.downloadComplete {
//                                    Text("complete download")
//                                    Spacer()
//                                    //                                    .onAppear {
//                                    //                                        // Schedule a notification 1 seconds after pressing the button
//                                    //                                        NotificationManager.shared.scheduleNotification(in: 1, title: fileName, body: "File downloaded successfully!", userInfo: ["url":destinationURL, "file": fileName, "status": true, "notification_type": "download_file"])
//                                    //                                    }
//                                    //                            } else if downloadManager.errorMessage != nil {
//                                    //                                Text("start download")
//                                    //                                    .onAppear{
//                                    //                                        // Schedule a notification 1 seconds after pressing the button
//                                    //                                        NotificationManager.shared.scheduleNotification(in: 1, title: fileName, body: "File downloading failed!", userInfo: ["url":destinationURL, "file": fileName, "status": false, "notification_type": "download_file"])
//                                    //                                        if fileNameIndex == index {
//                                    //                                            fileNameIndex = nil
//                                    //                                        }
//                                    //                                    }
//                                    //                                Spacer()
//                                } else {
//                                    Text("start download")
//                                        .onAppear{
//                                            if fileNameIndex == index {
//                                                fileNameIndex = nil
//                                            }
//                                        }
//
//                                }
//                            }
                        }
                        
                        //                        .lineLimit(1)
                        
                        //                    if !isUser { Spacer() }
                        Text(chat.created_at.formattedChatDate)
                            .font(MeiFontMontserrat.medium(size: 12))
                            .foregroundColor(MeiColor.gray)
                            .frame(alignment: isUser ? .trailing : .leading)
                        //                    if !isUser { Spacer() }
                    }
                    //                .frame(width: 100)
                    //                .background(.green)
                    //                Text(chat.created_at.formattedChatDate)
                    //                    .font(MeiFontMontserrat.medium(size: 12))
                    //                    .foregroundColor(MeiColor.gray)
                    //                    .frame(alignment: .trailing)
                    //                    .background(.green)
                    if !chat.attach_doc.isEmpty {
                        Text("\(LocalizedText.by_colon.localized()) \(chat.sender_name)")
                            .font(MeiFontMontserrat.medium(size: 8))
                            .foregroundColor(MeiColor.gray)
                    }
                    if !isUser {
                        Text("\(LocalizedText.by_colon.localized()) \(chat.sender_name)")
                            .font(MeiFontMontserrat.medium(size: 8))
                            .foregroundColor(MeiColor.gray)
                    }
                }
//                .padding(.vertical, 14.0)
//                .padding(.horizontal, 14.0)
                .padding(.all, 6.0)
                .background(isUser ? MeiColor.lightPink3 : MeiColor.lightGray3)
                .cornerRadius(7, corners: isUser ? [.bottomLeft, .bottomRight, .topLeft] : [.bottomLeft, .bottomRight, .topRight])
            }
            if isUser {
                Image("Vector 15")//"rightchattail")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 10, height: 9)
                    .frame(alignment: .leading)
                Circle().fill(MeiColor.lightPink3).frame(width: 22, height: 22).overlay(content: { Text("\(chat.sender_name.first ?? "-")").font(MeiFontMontserrat.semiBold(size: 10)).foregroundColor(MeiColor.red) }).padding(.leading,2.0).padding(.trailing,10.0)
            }
            if isUser == false {Spacer()}
        }
        .padding(.leading, isUser ? (((UIScreen.main.bounds.width-40)*35)/100) + 20 : 20)
        .padding(.trailing, !isUser ? (((UIScreen.main.bounds.width-40)*35)/100) + 20 : 20)
        .id(index)
        .onAppear{
            print("index: ",index)
        }
    }
        
    func chatold(_ index: Int,_ chat: Chat, isUser:Bool) -> some View {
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
                                    .scaledToFit()
                                    .aspectRatio(contentMode: .fill)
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
    
    
    var disputeConversationBottomView: some View {
        VStack {
            HStack {
                TextField(LocalizedText.type_your_message_here___.localized(), text: $viewModel.textMessage, onEditingChanged: { (editingChanged) in
                })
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
                .sheet(isPresented: $showDocumentPicker) {
                    DocumentPicker(
                        allowedTypes: [UTType.pdf, UTType.text], // Allow PDFs and Text files
                        onFilePicked: { url in
                            self.selectedFileURL = url
                            showDocumentPicker = false
                            focusedField = nil
                            viewModel.createMessageWithDocFile(file: url) { status, fileUrl  in
                                if status {
                                    if fileUrl.isEmpty == false {
                                        sendMessageWithSocket(message: viewModel.textMessage, fileURL: fileUrl)
                                    }
                                }
                            }
                        },
                        onCancel: {
                            showDocumentPicker = false
                        }
                    )
                }
                .alert(LocalizedText.app_name.localized(), isPresented: $showPhotoPickerOption) {
                    Button(LocalizedText.photo_library.localized(), role: .destructive) {
                        self.showPhotoLibrary = true
                    }
                    Button(LocalizedText.camera.localized(), role: .destructive) {
                        if Utility().isCameraAvailable() == true {
                            cameraManager.checkCameraPermission { isGranted, permissionStatus in
                                if permissionStatus == .notDetermined {
                                    if isGranted {
                                        self.showCamera = true
                                    }
                                } else if permissionStatus != .notDetermined && isGranted {
                                    self.showCamera = true
                                } else {
                                    viewModel.errorMessage = LocalizedText.go_to_settings_and_allow_the_required_permissions.localized()
                                    self.viewModel.showAlert = true
                                }
                            }
//                            cameraManager.checkCameraPermission()
//                            if cameraManager.cameraPermissionGranted {
//                                self.showCamera = true
//                            } else {
//                                viewModel.errorMessage = LocalizedText.go_to_settings_and_allow_the_required_permissions.localized()
//                                self.viewModel.showAlert = true
//                            }
                        } else {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                self.viewModel.errorMessage = LocalizedText.camera_is_not_available.localized()
                                self.viewModel.showAlert = true
                            }
                        }
                    }
                    Button(LocalizedText.document.localized(), role: .destructive) {
                        showDocumentPicker.toggle()
                    }
                    Button(LocalizedText.cancel.localized(), role: .cancel) {}
                } message: {
                    Text(LocalizedText.choose_photo_by.localized())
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
    
    private func downloadFile(_ fileURL: URL, chat: Chat) {
        print("download file even already exist in app folder")
        let attach_doc = chat.attach_doc.components(separatedBy: ".")
        let timeStamp = dateToString(Date(), formate: DateFormate.dd_MMM_yy_HHColonmmColonss)
        let file = (attach_doc.first?.split(separator: "/").last ?? "file")
        let ext =  "." + (fileURL.lastPathComponent.split(separator: ".").last ?? "")
        fileName = file + timeStamp + ext
        downloadManager.downloadFile(from: fileURL, to: destinationURL)
    }
    
    private func downloadFile(_ fileURL: URL) {
        print("check the file is downloaded or not before download to app folder then use below steps")
        fileName = fileURL.lastPathComponent
       // Get the URL for the file in the app's Documents directory
       if let localURL = downloadManager.getFileURL(for: fileURL.lastPathComponent) {
           if downloadManager.fileExists(at: localURL) {
               // If file exists, set isFileAvailable to true
               print("File already downloaded with fileName: \(fileName)")
           } else {
               print("File downloading process start")
               // If file does not exist, start downloading
               downloadManager.downloadFile(from: fileURL, to: destinationURL)
           }
       }
    }
    
    //MARK: Actoin
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        socketManager.disconnect()
        self.dismiss()
    }
    
    func actionAttachmentButtonold() {
       
    }
    
    func actionSendMessageButtonold() {
        self.demoData.append("cdscnb")
        self.scrollToBottom = true
        withAnimation {
//            scrollViewProxy?.scrollTo(demoData.count)
            scrollViewProxy?.scrollTo(endId)
        }
    }
    
    
    func actionAttachmentButton() {
        debugPrint("chat: action attachment")
        focusedField = nil
        showPhotoPickerOption.toggle()
    }
    
    func actionDownloadIconButton(_ index: Int,_ chat: Chat, isUser:Bool) {
        debugPrint("chat: action download icon")
        guard let fileURL = URL(string: ServerURL.baseUrl + chat.attach_doc) else  {
            return
        }
        fileNameIndex = index
        // download file even already exist in app folder
        downloadFile(fileURL, chat: chat)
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
    
//    messageData.put("sender_id", SharedPreferenceHelper.getint(Constants.userId))  // userId
//    messageData.put("booking_id", bookinId)
//    messageData.put("conversation_id", conversation_id)  // send from chat history detail api
//    messageData.put("participants_list", participantsList)  // supplierId
//    messageData.put("attach_doc", attach_doc)
//    messageData.put("body", message)
//    messageData.put("sender_name", sender_name)
    
    func sendMessageWithSocket(message: String, fileURL: String) {
        if socketManager.isSocketConnected {
            if let chat = viewModel.chats {
                let messageData: [String:Any] = [
                    "sender_name" : "\(Prefs.shared.isFirstName) \(Prefs.shared.isLastName)",
                    "sender_id" : chat.sender_id,
                    "booking_id" : chat.booking_id,
                    "conversation_id" : chat.conversation_id,
                    "participants_list" : chat.participants,
                    "attach_doc" : fileURL,//attach_doc
                    "body" : message
                ]
                debugPrint("sendMessage: ",messageData)
                socketManager.sendMessage(messageData: messageData)
//                viewModel.addSendMessage(chat: Chat(attach_doc: fileURL, body: message, conversation_id: chat.conversation_id, created_at: dateToString(Date(), formate: "yyyy-MM-dd'T'HH:mm:ss"), id: -1, message_status: "", sender_id: chat.sender_id, sender_name: "\(Prefs.shared.isFirstName) \(Prefs.shared.isLastName)"))
                viewModel.textMessage = ""
            }
        }
    }
    
}

//#Preview {
//    DisputeConversationView()
//}
