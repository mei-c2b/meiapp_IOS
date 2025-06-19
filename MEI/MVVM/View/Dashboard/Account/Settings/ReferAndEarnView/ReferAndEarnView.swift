//
//  ReferAndEarnView.swift
//  MEI
//
//  Created by Visions  IOS on 05/05/25.
//

import SwiftUI

struct ReferAndEarnView: View {
        
    @Environment(\.dismiss) var dismiss
    @State var isShowingReferNow: Bool = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Top Header
            VStack(alignment: .leading, spacing: 0) {
                Spacer()
                    .frame(height: Constant.safeArea.top)
                HStack {
                    Button(action: {
                        // Back action
                        actionBackButton()
                    }) {
                        Image(.iconBack)
                            .renderingMode(.template)
                            .tint(MeiColor.white)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 20,height: 20)
                    }
                    
                    Spacer()
                    
                    Text(LocalizedText.refer_and_earn.localized())
                        .font(MeiFontMontserrat.bold(size: 16))
                        .foregroundColor(MeiColor.white)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    // Empty space to balance the back button
                    Image(.iconBack)
                        .renderingMode(.template)
                        .tint(.clear)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 20,height: 20)
                        .foregroundColor(.clear)
                }
                .frame(height: 60.0)
                VStack(alignment: .leading, spacing: 6) {
                    HStack(alignment: .top) {
                        Text(LocalizedText.refer_friends.localized())
                            .font(MeiFontMontserrat.bold(size: 22.0))
                            .foregroundColor(.white)
                            .padding(.top, 40)
                        Spacer()
                        Image("coin")
                            .frame(width: 68.0,height: 68.0)
                    }
                    .padding(.top, 5)
                    
                    Text(LocalizedText.earn_external_rewards.localized())
                        .font(MeiFontMontserrat.bold(size: 22.0))
                        .foregroundColor(.white)
                        .padding(.bottom, 28)
                }
            }
            .padding(.horizontal,20)
            
            .background((LinearGradient.buttonGradient))
            .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
            
            
            // "How it works" Section
            VStack(alignment: .leading, spacing: 0) {
                Text(LocalizedText.how_it_works.localized())
                //                    .font(.headline)
                    .font(MeiFontMontserrat.extraBold(size: 15))
                    .foregroundColor(.black)
                
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 6, height: 6)
                            .padding(.top, 6)
                        
                        Text(LocalizedText.tap_the_refer_now_button_on_this_page_to_send_your_personalized_referral_code_to_friends_via_your_favorite_apps.localized())
                        //                            .font(.subheadline)
                            .font(MeiFontMontserrat.semiBold(size: 13))
                            .foregroundColor(.black)
                            .padding(.bottom, 22)
                    }
                    .overlay {
                        HStack {
                            VStack {
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: 6, height: 6)
                                    .padding(.top, 6)
                                Capsule().fill(.red).frame(width:2)
                            }
                            Spacer()
                        }
                    }
                    
                    HStack(alignment: .top) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 6, height: 6)
                            .padding(.top, 6)
                        
                        Text(LocalizedText.once_they_sign_up_and_purchases_an_annual_subscription_for_the_first_time.localized())
                        //                            .font(.subheadline)
                            .font(MeiFontMontserrat.semiBold(size: 13))
                            .foregroundColor(.black)
                            .padding(.bottom, 22)
                    }
                    .overlay {
                        HStack {
                            VStack {
                                Circle()
                                    .fill(Color.red)
                                    .frame(width: 6, height: 6)
                                    .padding(.top, 6)
                                Capsule().fill(.red).frame(width:2)
                            }
                            Spacer()
                        }
                    }
                    
                    HStack(alignment: .top) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 6, height: 6)
                            .padding(.top, 6)
                        
                        Text(LocalizedText.referral_bonus_will_be_credited_to_your_account.localized())
                        //                            .font(.subheadline)
                            .font(MeiFontMontserrat.semiBold(size: 13))
                            .foregroundColor(.black)
                    }
                }
                .padding(.top, 22)
            }
            .padding(15)
            .background(MeiColor.lightPink)
            .cornerRadius(20)
            .padding(20)
            
            Spacer()
            Button {
                actionReferNowButton()
            } label: {
                Text(LocalizedText.refer_now.localized().uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
                    .frame(height: 50)
                    .background(LinearGradient.buttonGradient)
                    .clipShape(RoundedRectangle(cornerRadius: 7.0))
            }
            .padding(20)
            
        }
        .sheet(isPresented: $isShowingReferNow) {
            ActivityViewController(items: ["\(String(format: "Use the referral code %@ to enjoy exclusive rewards or discounts on your next purchase.".localized(), arguments: [Prefs.shared.isReferralCode]))"])
        }
        .onAppear {
            self.enableLightStatusBar(viewName: .ReferAndEarnView)
        }
        .navigationBarHidden(true)
        .edgesIgnoringSafeArea(.top)
    }
    
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("refer and earn: action back")
        self.dismiss()
    }
    
    //this function called when refer now button on tapped
    func actionReferNowButton() {
        debugPrint("refer and earn: action refer now")
        isShowingReferNow.toggle()
    }
}

#Preview {
    ReferAndEarnView()
}
