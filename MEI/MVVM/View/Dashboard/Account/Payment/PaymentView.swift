//
//  PaymentView.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import SwiftUI

struct PaymentView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = PaymentViewModel()
    @State var selectedSubscriptionIndex: Int?
//    @State var isActiveDashboardView: Bool = false
    
    @State var subscriptions = [
        MeiSubscription(id: "1", price: 500.00, name: LocalizedText.monthly_subscription.localized(), currency_code: "US", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true),
        MeiSubscription(id: "2", price: 1500.00, name: LocalizedText.annual_subscription.localized(), currency_code: "US", currency_symbol: Constant.currencySymbol, creation_date: "23 july 2023", isActive: true)
    ]
    
    var body: some View {
        VStack {
//            NavigationLink(destination: DashboardView(selectedTab: DashboardScreens.account.rawValue), isActive: $isActiveDashboardView) {
//                EmptyView()
//            }
            paymentHeaderView
            ScrollView() {
                aboutPayment
                subscriptionOption
            }
            .onAppear {
                        UIScrollView.appearance().bounces = false
                    }
            .onDisappear() {
                        UIScrollView.appearance().bounces = true
                    }
            paymentProceedButton
        }
        .navigationBarHidden(true)
    }
    
    var paymentHeaderView: some View {
        VStack {
            HStack(spacing: 20) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.payment_type.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .frame(height: 21)
            .padding(20)
        }
    }
    
    var aboutPayment: some View {
        VStack {
            VStack(alignment: .leading, spacing: 30) {
                ForEach(viewModel.paymentInfo, id: \.self) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Circle()
                            .fill(MeiColor.red)
                            .frame(width: 7, height: 7)
                            .padding(.top, 4)
                        Text(item)
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                    }
                }
            }
            .padding(EdgeInsets(top: 30, leading: 15, bottom: 30, trailing: 15))
            .background(MeiColor.lightPink)
            .cornerRadius(20)
        }
        .padding(EdgeInsets(top: 10, leading: 20, bottom: 30, trailing: 20))
    }
    
    var subscriptionOption: some View {
        GeometryReader { proxy in
            VStack(spacing: 20){
                ForEach(Array(subscriptions.enumerated()), id:\.offset) { index, subscription in
                    HStack(spacing: 0) {
                        HStack(spacing: 0){
                                Spacer().frame(width: 14)
                                Button { } label: {
                                    Image(selectedSubscriptionIndex == index ? .iconSelectedSubscription : .iconUnselectedSubscription)
                                        .frame(width: 20, height: 20)
                                }
                                .allowsHitTesting(false)
                                Spacer().frame(width: 9)
                                Text(subscription.currency_symbol)
                                    .font(MeiFontMontserrat.medium(size: 16))
                                    .foregroundColor(MeiColor.black)
                                Spacer().frame(width: 2)
                                Text("\(subscription.price, specifier: "%.2f")")
                                    .font(MeiFontMontserrat.bold(size: 22))
                                    .foregroundColor(MeiColor.black)
                                    .frame(width: 100, alignment: .leading)
                                    .multilineTextAlignment(.leading)
                            }
                            .frame(width: 154)
                           
                            HStack(spacing: 0) {
                                Spacer().frame(width: 10)
                                Divider().padding(.vertical, 16)
                                Spacer().frame(width: 10)
                                Text(subscription.name)
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .padding(0)
                                Spacer()
                                Spacer().frame(width: 14)
                            }
                            .frame(width:proxy.size.width - 184)
                            
                    }
                    .frame(width: proxy.size.width-40)
                    .frame(minHeight: 62)
                    .overlay {
                        RoundedRectangle(cornerRadius: 15.0)
                            .stroke(selectedSubscriptionIndex == index ? MeiColor.red : MeiColor.gray, lineWidth: 1)
                            
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        self.selectedSubscriptionIndex = selectedSubscriptionIndex == index ? nil : index
                    }
                }
            }
            .padding(.all, 20)
        }
    }
    
    var paymentProceedButton: some View {
            Button {
                actionProceedButton()
            } label: {
                Text(LocalizedText.proceed.localized().uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
            .padding(20.0)
    }
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    //this function called when proceed button on tapped.
    func actionProceedButton() {
        debugPrint("action proceed button")
        if selectedSubscriptionIndex != nil {
//            self.isActiveDashboardView = true
            appRootManager.currentRoot = .dashboard
        }
    }

}

#Preview {
    PaymentView()
}
