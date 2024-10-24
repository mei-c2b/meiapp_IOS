//
//  ChatView.swift
//  MEI
//
//  Created by Visions  IOS on 31/07/24.
//

import SwiftUI

struct ChatView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = ChatViewModel()
    @State private var textMessage: String = ""
    @State var geometrySize: CGSize = CGSizeZero
    @State var listSize: CGSize = CGSizeZero
    @State var scrollViewProxy: ScrollViewProxy?
    @State private var scrollToBottom: Bool = false
    @State var demoData: [String] = []
    private let endId: String = "3456"
    @State var participant: ChatModel?
    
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
                        ForEach(Array(demoData.enumerated()), id: \.offset) { index, chat in
                            self.chat(index, chat, isUser: index%2 == 0)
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
    
    func chat(_ index: Int,_ chat: String, isUser:Bool) -> some View {
        
        HStack {
            VStack(spacing: 14) {
                HStack {
                    Text("Lorem ipsum dolor sit amet, consectetur adipiscing.")
                        .font(MeiFontMontserrat.medium(size: 14))
                        .foregroundColor(MeiColor.black)
                    Spacer()
                }
                .padding(.horizontal, 14)
                .padding(.top, 14)
                HStack {
                    Spacer()
                    Text("10:50")
                        .font(MeiFontMontserrat.medium(size: 12))
                        .foregroundColor(MeiColor.gray)
                }
                .padding(.horizontal, 14)
                .padding(.bottom, 14)
            }
            .background(isUser ? MeiColor.lightPink2 : MeiColor.lightGray)
            .cornerRadius(7)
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
                TextField(LocalizedText.type_your_message_here___.localized(), text: $textMessage, onEditingChanged: { (editingChanged) in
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
    }
    //MARK: Function
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
    func actionAttachmentButton() {
       
    }
    
    func actionSendMessageButton() {
        self.demoData.append("cdscnb")
        self.scrollToBottom = true
        withAnimation {
//            scrollViewProxy?.scrollTo(demoData.count)
            scrollViewProxy?.scrollTo(endId)
        }
    }
}

#Preview {
    ChatView()
}
