//
//  DisputeConversationView.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct DisputeConversationView: View {
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @State private var textMessage: String = ""
    @State var scrollViewProxy: ScrollViewProxy?
    @State private var scrollToBottom: Bool = false
    @State var demoData: [String] = []
    private let endId: String = "3456"
    
    //MARK: View
    var body: some View {
        VStack(spacing:0) {
            disputeConversationHeader
            disputeConversationInfomation
            disputeConversationSubHeader
            disputeConversationList
            disputeConversationBottomView
        }
        .navigationBarHidden(true)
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
                Text(LocalizedText.order_number_colon.localized())
                    .font(MeiFontMontserrat.bold(size: 13.0))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                    .padding(.bottom,10)
                Spacer()
                Text("#307-002-123")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundColor(MeiColor.gray)
                    .lineLimit(1)
            }
            Text(LocalizedText.reason.localized())
                .font(MeiFontMontserrat.bold(size: 13.0))
                .foregroundColor(MeiColor.black)
                .lineLimit(1)
            Text("Lorem ipsum dolor sit amet, consectetur adipisci amt. Lorem ipsum dolor sit amet, consectetur cin  ipsum.")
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
    
    
    var disputeConversationBottomView: some View {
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
    
    //MARK: Actoin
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
    DisputeConversationView()
}
