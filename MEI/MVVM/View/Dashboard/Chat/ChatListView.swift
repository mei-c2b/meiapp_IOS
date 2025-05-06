//
//  ChatListView.swift
//  MEI
//
//  Created by Visions  IOS on 16/07/24.
//

import SwiftUI

struct ChatListView: View {
//    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var networkMonitor: NetworkMonitor
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var viewModel = ChatListViewModel()
//    @State private var isActiveLoginView: Bool = false
    @State private var isActiveChatView: Bool = false
//    @State var colorScheme: ColorScheme = .light
    @Environment(\.colorScheme) var colorScheme
    
    //MARK: View
    var body: some View {
        if networkMonitor.isConnected {
            if #available(iOS 16.0, *) {
                mainView
                    .navigationDestination(isPresented: $isActiveChatView) {
                        ChatView(participant: $viewModel.selectedChat)
                    }
            } else {
                NavigationLink(destination: ChatView(participant: $viewModel.selectedChat), isActive: $isActiveChatView){
                    EmptyView()
                }
                mainView
            }
        } else {
            NoNetworkView()
                .onAppear {
                    self.enableLightStatusBar(viewName: .None)
                }
        }
    }
    
    var mainView: some View {
        ZStack {
        VStack(spacing: 0) {
            if (Prefs.shared.isAccessToken.isEmpty == true) {
                //                NavigationLink(destination: LoginView(isComingFrom: .ChatListView), isActive: $isActiveLoginView){
                //                    EmptyView()
                //                }
                guestUserChatView
                    .onAppear {
                        self.enableLightStatusBar(viewName: .None)
                    }
            } else {
//                NavigationLink(destination: ChatView(participant: $viewModel.selectedChat), isActive: $isActiveChatView){
//                    EmptyView()
//                }
                chatHeaderView
                chatsList
                    .alert(isPresented: $viewModel.showAlert) {
                        Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
                    }
                    .onAppear {
                        self.enableLightStatusBar(viewName: .ChatListView)
                    }
            }
        }
        // .environment(\.colorScheme, .dark)
        .background(.white)
        //        .preferredColorScheme(colorScheme)
        //        .onAppear{
        //            colorScheme = .dark
        //        }
        //        .onDisappear{
        //            colorScheme = .light
        //        }
//        .onAppear{
//            SocketHelper.shared.connectSocket { isConnected in
//                print("connectSocket is connected: \(isConnected)")
//            }
//        }
//        .onDisappear{
//            print("Socket disconnect by chat view")
//            SocketHelper.shared.disconnectSocket()
//        }
            if viewModel.isLoading {
                SpinnerView()
            }
    }
    }
    
    var guestUserChatView: some View {
        GeometryReader { geometryReader in
            VStack {
                Text(LocalizedText.chats.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.top,20)
                VStack {
                    Spacer()
                    Image(.iconChats)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 85)
                    Spacer()
                }
                .frame(height: geometryReader.size.height*0.44)
                ZStack {
                    
                    VStack(spacing: 20.0) {
//                        Text(LocalizedText.you_dont_have_any_messages_yet.localized()) //before use message
                        Text(LocalizedText.login_required.localized())
                            .font(MeiFontMontserrat.medium(size: 20))
                            .foregroundColor(MeiColor.black)
                            .multilineTextAlignment(.center)
                        Button(action: {
                            actionLoginButton()
                        }, label: {
                            Text(LocalizedText.login.localized().uppercased())
                                .font(MeiFontMontserrat.extraBold(size: 16))
                                .foregroundColor(MeiColor.white)
                                .padding(.horizontal, 20)
                        })
                        .frame(height: 36)
                        .background(LinearGradient.buttonGradient)
                        .clipShape(RoundedRectangle(cornerRadius: 7.0))
                    }
                    
                }
                Spacer()
            }
            .frame(width: geometryReader.size.width)
        }
    }
    
    var chatHeaderView: some View {
        VStack(spacing: 0) {
            GeometryReader { geometryReader in
                VStack(spacing: 0) {
                    Spacer()
                        .frame(height: geometryReader.safeAreaInsets.top)
                    VStack(spacing: 0) {
                        Text(LocalizedText.chats.localized())
                            .font(MeiFontMontserrat.bold(size: 16.0))
                            .foregroundColor(MeiColor.white)
                            .frame(height: 20)
                            .padding(.vertical, 20)
                    }
                    HStack {
                        HStack{
                            TextField("", text: $viewModel.searchText, prompt: Text(LocalizedText.search___.localized()).foregroundColor(MeiColor.white).font(MeiFontMontserrat.medium(size: 12.0)))
                                .font(MeiFontMontserrat.medium(size: 12.0))
                                .foregroundColor(MeiColor.white)
                                .onSubmit {
                                    actionSearchButton()
                                }
                                .accentColor(.white)
                            Button {
                                actionSearchButton()
                            } label: {
                                Image(.iconSearch)
                                    .frame(width: 16.0, height: 16.0)
                            }
                            .padding(.vertical, 12.0)
                        }
                        .frame(height:40.0)
                        .padding(.horizontal, 14.0)
                        .background(MeiColor.midRed)
                        .cornerRadius(4.0)
                    }
                    .frame(height:40.0)
                    .padding(.bottom, 23.0)
                }
                .padding(.horizontal, 20)
                .background(LinearGradient.gradient)
                .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
                .ignoresSafeArea(edges: .top)
                
            }
        }.frame(height: 123)
    }
    
    var chatsList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 0) {
                        ForEach(Array(viewModel.chats.enumerated()), id: \.offset) { index, item in
                            chat(index,item)
                        }
                    }
                    .padding(.all, 20)
                }
                .onAppear {
                    viewModel.fetchChats { status in }
                }
                .overlay{
                    if viewModel.chats.isEmpty && !viewModel.isLoading {
                            NoDataFoundView()
                    }
                }
                .refreshable {
                    viewModel.fetchChats { status in }
                }
            }
    }
    
    func chat(_ index: Int,_ chat: ChatList) -> some View {
        return HStack(spacing: 0) {
            ZStack {
                VStack(spacing: 0) {
                    Spacer()
                    Divider()
                }
                HStack(alignment: .top, spacing: 14.0) {
                    AsyncImage(url: URL(string: ServerURL.imageUrl+chat.profile_img)) { phase in
                        switch phase {
                        case .failure:
                            Image(.placeholderProfile)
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
                        
                        .frame(width: 45, height: 45)
                        .clipShape(Circle())
                        .shadow(color: MeiColor.black.opacity(0.25), radius: 4, x: 0, y: 1)
                    VStack(spacing:5.0) {
                        HStack {
                            Text(chat.user_name.isEmpty ? LocalizedText.anonymous_user : chat.user_name)
                                .font(MeiFontMontserrat.semiBold(size: 15))
                                .lineLimit(1)
                            Spacer()
                        }
                        HStack(spacing:2) {
                            if chat.last_message?.body.isEmpty == false {
                                
                                Text(chat.last_message?.body ?? "") // before use
                                //                            Text(chat.last_message)
                                    .font(MeiFontMontserrat.medium(size: 13))
                                    .foregroundStyle(MeiColor.gray)
                                    .lineLimit(2)
                            } else if chat.last_message?.attach_doc.isEmpty == false {
                                Image("chat_doc_placeholder")
                                    .resizable()
                                    .scaledToFit()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 20,height: 20)
                            }
                            Spacer()
                        }
                        HStack(alignment:.top,spacing:2) {
                            Spacer()
                            Text(chat.created_at.formattedChatDate)
                                    .font(MeiFontMontserrat.medium(size: 11))
                                    .foregroundStyle(MeiColor.midLightGray)
                                    .lineLimit(1)
                               
                            }
                    }
                }
                .padding(.top, 15)
                .padding(.bottom, 6)
            }
            .onTapGesture {
                debugPrint("chat list: open chat")
                viewModel.selectedChat = chat
                self.isActiveChatView = true
            }
        }
    }
    
    //MARK: Action
    //this function called when serach icon button on tapped.
    func actionSearchButton() {
        debugPrint("chat list: action search")
        viewModel.fetchChats { status in }
    }
    
    //this function called when login button on tapped.
    func actionLoginButton() {
        //navigate to Login screen
        debugPrint("chat list: action Login")
//        self.isActiveLoginView = true
        appRootManager.currentRoot = .authentication
//        dismiss()
    }
    
}

#Preview {
    ChatListView()
}
