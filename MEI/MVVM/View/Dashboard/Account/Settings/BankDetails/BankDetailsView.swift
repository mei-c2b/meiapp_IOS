//
//  BankDetailsView.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import SwiftUI

struct BankDetailsView: View {
    @Environment(\.openURL) var openURL
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = BankDetailsViewModel()
    @State private var blockAddAccount: Bool = false
    @State var isNavigatedBack: Bool = false
    
    var body: some View {
        ZStack {
            if viewModel.accountLinkUrl != nil {
                VStack(spacing:0) {
                    bankDetailsHeader
//                    WebView(url: viewModel.accountLinkUrl!.absoluteString,
//                            onPageFinished: {
//                        print("Page finished loading!")
//                    },
//                            onPageFailed: { error in
//                        print("Failed to load page: \(error.localizedDescription)")
//                        viewModel.accountLinkUrl = nil
//                    },onBackButtonPressed: {
//                        print("Back button pressed!")
//                        viewModel.accountLinkUrl = nil
//                        // Call your custom function here
//                    })
                    WebViewe(url: viewModel.accountLinkUrl!, isNavigatedBack: $isNavigatedBack)
                                       .onChange(of: isNavigatedBack) { newValue in
                                           if newValue {
                                               // Perform the action when navigated back
                                               print("User navigated back!")
                                               // Reset the flag
                                               if newValue == true {
                                                   isNavigatedBack = false
                                                   viewModel.accountLinkUrl = nil
                                               }
                                           }
                                       }
                }
            } else {
                
                VStack(spacing:0) {
                    bankDetailsHeader
                    if viewModel.bankAccountDetails?.status.isEmpty == false {
                        
                        if let bankInfo: BankInfo = viewModel.bankAccountDetails?.bank_info.first {
                            self.bankDetail(0, bankInfo)
                                .padding(EdgeInsets(top: 0, leading: 20, bottom: 20, trailing: 20))
                        } else {
                            addBankDetailView
                        }
                        Spacer()
//                    if viewModel.bankAccountDetails?.status == BankAccountStatus.complete.rawValue {
//                        bankDetailsList
                    } else {
//                        addBankDetail
//                        addBankDetailView
                        Spacer()
                            .onAppear{
//                                actionAddBankDetail()
                            }
                    }
                }
                .task {
                    viewModel.callBankAccountDetailsApi { status in
                        if status == false {
                            if viewModel.bankAccountDetails == nil {
                                actionAddBankDetail()
                            }
                        }
                    }
//                    viewModel.callStripeWebhookApi { status in
//                        
//                    }
                }
                .onReceive(NotificationCenter.default.publisher(for: .didReceiveURL)) { notification in
                    if let receivedURL = notification.object as? URL {
                        //                                    url = receivedURL
                        print("receivedURL: \(receivedURL)")
                    }
                }
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        .navigationBarHidden(true)
    }
    
    var addBankDetail: some View {
            VStack(spacing: 20.0) {
                Spacer()
//                    Text(LocalizedText.bank.localized())
//                        .font(MeiFontMontserrat.medium(size: 20))
//                        .foregroundColor(MeiColor.black)
//                        .multilineTextAlignment(.center)
                Button(action: {
                    actionAddBankDetail()
                }, label: {
                    Text(LocalizedText.add_bank_details.localized())
                        .font(MeiFontMontserrat.extraBold(size: 16))
                        .foregroundColor(MeiColor.white)
                        .padding(.horizontal, 20)
                })
                .frame(height: 36)
                .background(LinearGradient.buttonGradient)
                .clipShape(RoundedRectangle(cornerRadius: 7.0))
                Spacer()
            }
        .alert(isPresented: $viewModel.showAlert) {
            Alert(title:
                    Text(LocalizedText.alert.localized().capitalized),
                  message: Text(viewModel.errorMessage ?? ""),
                  dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
            })
        }
    }
    
    var bankDetailsHeader: some View {
        VStack {
            HStack(spacing: .leastNormalMagnitude) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 8, height: 13)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.bank_account_details.localized())
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                Spacer()
                Spacer().frame(width: 20)
            }
            .frame(height: 21)
            .padding(20)
        }
    }
    
    var bankDetailsList: some View {
            VStack(spacing:0) {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
//                        ForEach(Array(viewModel.bankDetails.enumerated()), id: \.offset) { index, bankDetail in
                        ForEach(Array((viewModel.bankAccountDetails?.bank_info ?? []).enumerated()), id: \.offset) { index, bankDetail in
                            self.bankDetail(index, bankDetail)
                        }
                    }
                    .padding(EdgeInsets(top: 0, leading: 20, bottom: 20, trailing: 20))
                }
                .onAppear() {
//                    viewModel.fetchBankDetails()
                }
                .padding(.top, 10)
            }
    }
    
    func bankDetail(_ index: Int,_ bankDetail: BankInfo) -> some View {
        VStack {
            HStack{
                Text(LocalizedText.bank_details.localized())
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.black)
                Spacer()
                Button {
                    actionAddBankDetail()
                } label: {
                    Image(.iconEdit)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 15, height: 15)
                }
                .frame(width: 36, height: 36)
                .background(MeiColor.red)
                .clipShape(Circle())
            }
            HStack{
                Text(bankDetail.bank_name)
                    .font(MeiFontMontserrat.medium(size: 13))
                    .foregroundColor(MeiColor.gray)
                Spacer()
                Text(viewModel.bankAccountDetails?.status == BankAccountStatus.pending.rawValue ? LocalizedText.pending.localized() : LocalizedText.verified.localized())
                    .font(MeiFontMontserrat.medium(size: 13))
//                    .foregroundColor(viewModel.bankAccountDetails?.status == BankAccountStatus.pending.rawValue ? MeiColor.red : MeiColor.green)
                    .foregroundColor(MeiColor.green)
            }
            VStack {
                Spacer()
                Text("**** **** "+"\(bankDetail.last_four)")
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.gray)
            }
        }
        .frame(height: 105)
        .padding(14)
        .background(MeiColor.customPink)
        .clipShape(RoundedCorner(radius: 20))
    }
    
    var addBankDetailView: some View {
        VStack {
            HStack{
                Text(LocalizedText.bank_details.localized())
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.black)
                Spacer()
                Button {
                    actionAddBankDetail()
                } label: {
                    Image(.iconEdit)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 15, height: 15)
                }
                .frame(width: 36, height: 36)
                .background(MeiColor.red)
                .clipShape(Circle())
            }
            HStack{
                Text("")
                    .font(MeiFontMontserrat.medium(size: 13))
                    .foregroundColor(MeiColor.gray)
                Spacer()
                Text(viewModel.bankAccountDetails?.status == BankAccountStatus.pending.rawValue ? LocalizedText.pending.localized() : LocalizedText.verified.localized())
                    .font(MeiFontMontserrat.medium(size: 13))
//                    .foregroundColor(viewModel.bankAccountDetails?.status == BankAccountStatus.pending.rawValue ? MeiColor.red : MeiColor.green)
                    .foregroundColor(MeiColor.green)
            }
            VStack {
                Spacer()
                Text("")
                    .font(MeiFontMontserrat.semiBold(size: 15))
                    .foregroundColor(MeiColor.gray)
            }
        }
        .frame(height: 105)
        .padding(14)
        .background(MeiColor.customPink)
        .clipShape(RoundedCorner(radius: 20))
        .padding(20)
    }
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
    func actionAddBankDetail() {
        blockAddAccount = true
        viewModel.callCreateConnectedAccountApi { status, accountLinkUrl  in
            blockAddAccount = false
            if let linkURL: URL = accountLinkUrl {
                self.viewModel.accountLinkUrl = linkURL
//                openURL(linkURL) { accepted in
//                    print("accepted: \(accepted)")
//                }
            }
            if status == false {
                
            }
        }
    }
    
}

#Preview {
    BankDetailsView()
}
