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
    @StateObject private var viewModel = DisputeViewModel()
    @State private var selectedDispute: DisputeChatList?
    
    //MARK: View
    var body: some View {
        ZStack {
//            VStack(spacing:0) {
//                NavigationLink(destination: DisputeConversationView(dispute:$selectedDispute), isActive: $isActiveDisputeConversationView) {
//                    EmptyView()
//                }
//                disputeHeader
//                disputeList
//            }
            VStack {
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActiveDisputeConversationView) {
                            DisputeConversationView(dispute:$selectedDispute)
                        }
                } else {
                    NavigationLink(destination: DisputeConversationView(dispute:$selectedDispute), isActive: $isActiveDisputeConversationView) {
                        EmptyView()
                    }
                    mainView
                }
            }
            .task {
                viewModel.fetchDisputies { status in }
            }
            .navigationBarHidden(true)
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    private var mainView: some View {
        VStack(spacing:0) {
            disputeHeader
            disputeList
        }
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
                ForEach(Array(viewModel.disputies.enumerated()), id: \.offset) { index, dispute in
                    self.dispute(index, dispute)
                        .onAppear{
                            if index == viewModel.disputies.count-1 {
                                print("dispute index :",index,"order: ",index+1)
                                viewModel.loadMoreDispute()
                            }
                        }
                }
            }
            .padding(.horizontal,20)
            .padding(.top,10)
            .padding(.bottom,20)
        }
        .overlay {
            if !viewModel.isLoading  && viewModel.disputies.isEmpty {
                NoDataFoundView()
            }
        }
        .refreshable {
            viewModel.fetchDisputies { status in }
        }
    }
    
    func dispute(_ index: Int,_ dispute: DisputeChatList) -> some View {
        VStack(alignment:.leading,spacing:10) {
            HStack {
                Spacer()
                Text(dispute.dispute_status == "0" ? LocalizedText.open.localized() :  LocalizedText.close.localized())
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundColor(dispute.dispute_status == "0" ? MeiColor.yellow : MeiColor.green)
                    .lineLimit(1)
            }
            HStack {
                Text(LocalizedText.order_number_colon.localized())
                    .font(MeiFontMontserrat.bold(size: 13.0))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                    .padding(.bottom,10)
                Spacer()
                Text(dispute.order_number)
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundColor(MeiColor.gray)
                    .lineLimit(1)
            }
            Text(LocalizedText.reason.localized())
                .font(MeiFontMontserrat.bold(size: 13.0))
                .foregroundColor(MeiColor.black)
                .lineLimit(1)
            Text(dispute.dispute_reason)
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
    
    func actionDisputeViewTapGesture(_ index: Int,_ dispute: DisputeChatList) {
        //navigate to DisputeConversation screen
        debugPrint("action DisputeViewTap")
        selectedDispute = dispute
        self.isActiveDisputeConversationView = true
    }
    
}

#Preview {
    DisputeView()
}
