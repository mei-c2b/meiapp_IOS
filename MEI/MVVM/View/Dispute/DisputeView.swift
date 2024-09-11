//
//  DisputeView.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct DisputeView: View {
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @State private var isActiveDisputeConversationView: Bool = false
    
    //MARK: View
    var body: some View {
        VStack(spacing:0) {
            NavigationLink(destination: DisputeConversationView(), isActive: $isActiveDisputeConversationView) {
                EmptyView()
            }
            disputeHeader
            disputeList
        }
        .navigationBarHidden(true)
    }
    
    var disputeHeader: some View {
        VStack(spacing:0) {
            HStack(spacing:0) {
                Button(action: { actionBackButton() }) {
                    Image(.iconBack)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6,height: 11)
                }
                .frame(width: 20,height: 20)
                Text(LocalizedText.disputes.localized())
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
    
    var disputeList: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible())], spacing:20) {
                ForEach(0...5, id: \.self) { index in
                    self.dispute(index, index)
                }
            }
            .padding(.horizontal,20)
            .padding(.top,10)
            .padding(.bottom,20)
        }
    }
    
    func dispute(_ index: Int,_ dispute: Int) -> some View {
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
        .padding(20)
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(MeiColor.lightGray, lineWidth: 1)
        }
        .onTapGesture {
            self.actionDisputeViewTapGesture(index, dispute)
        }
    }
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
    func actionDisputeViewTapGesture(_ index: Int,_ dispute: Int) {
        //navigate to DisputeConversation screen
        debugPrint("action DisputeViewTap")
        self.isActiveDisputeConversationView = true
    }
    
}

#Preview {
    DisputeView()
}
