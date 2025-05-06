//
//  RewardAndEarningsView.swift
//  MEI
//
//  Created by Visions  IOS on 05/05/25.
//

import SwiftUI

struct RewardAndEarningsView: View {
    
    @Environment(\.dismiss) var dismiss
    let availablePoints = 235
    let claimedPoints = 1000

    @State var referredUsers: [ReferredUser] = []

    var body: some View {
        VStack(spacing: 0) {
            // Navigation Header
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

                    Text(LocalizedText.refer_friends.localized())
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
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("1,1563")
                            .font(MeiFontMontserrat.bold(size: 28.0))
                            .foregroundColor(.white)
                            .padding(.top, 15) //40
                        
                        Text(LocalizedText.total_points.localized())
                            .font(MeiFontMontserrat.semiBold(size: 15.0))
                            .foregroundColor(.white)
                            .padding(.bottom, 24)
                    }
                    Spacer()
                    Image("coin") //("rewards")
                        .frame(width: 62.0,height: 62.0)
                        .padding(.bottom, 20)
                }
//                .padding(.top, 5)
            }
            .onAppear(perform: {
                referredUsers = [
                    ReferredUser(name: "John Doe", points: 23, date: "24 April 2025"),
                    ReferredUser(name: "John Doe", points: 12, date: "24 April 2025"),
                    ReferredUser(name: "John Doe", points: 18, date: "24 April 2025"),
                    ReferredUser(name: "John Doe", points: 22, date: "24 April 2025"),
                ]
            })
            .padding(.horizontal,20)
            .background((LinearGradient.buttonGradient))
            .cornerRadius(30, corners: [.bottomLeft, .bottomRight])
            
            
        
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text(LocalizedText.overview.localized())
                        .font(MeiFontMontserrat.bold(size: 15.0))

                    HStack(spacing: 20) {
                        PointsCardView(icon: "wallet", value: availablePoints, label: LocalizedText.available_points.localized(), bgColor: MeiColor.lightPink)
                        PointsCardView(icon: "gift", value: claimedPoints, label: LocalizedText.claimed_points.localized(), bgColor: MeiColor.lightPink)
                    }
                   

                    Text(LocalizedText.referred_user_list.localized())
                        .font(MeiFontMontserrat.bold(size: 15.0))
                        .padding(.top, 10)

                    ForEach(referredUsers) { user in
                        ReferralCardView(user: user)
                    }

                    Spacer()
                }
                .padding(20)
            }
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
        debugPrint("reward and earnings: action back")
        self.dismiss()
    }
    
}

#Preview {
    RewardAndEarningsView()
}


// MARK: - Components

struct PointsCardView: View {
    let icon: String
    let value: Int
    let label: String
    let bgColor: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(icon)
                Text("\(value)")
                    .font(MeiFontMontserrat.bold(size: 22.0))
                    .foregroundColor(.black)
                Spacer()
            }

            Text(label)
                .font(MeiFontMontserrat.semiBold(size: 13.0))
                .foregroundColor(.black)
        }
        .padding(16)
        .frame(width: (UIScreen.main.bounds.width-60)/2, height: 100)
        .background(bgColor)
        .cornerRadius(15)
        .frame(maxWidth: .infinity)
    }
}

struct ReferralCardView: View {
    let user: ReferredUser

    var body: some View {
        HStack(alignment:.center, spacing: 16) {
            Image("placeholder_profile")
                .resizable()
                .scaledToFit()
                .frame(width: 75, height: 75)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 6) {
                Text(user.name)
                    .font(MeiFontMontserrat.semiBold(size: 15.0))
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("Annual Subscription")
                    .font(MeiFontMontserrat.semiBold(size: 13.0))
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text("\(user.points) \(LocalizedText.points.localized())")
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundColor(MeiColor.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            .overlay(content: {
                VStack(alignment: .trailing) {
                        HStack(spacing:5) {
                            Spacer()
                            Image("icon_calendar2")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 11.0, height: 11.0)
                            Text(user.date)
                                .font(MeiFontMontserrat.medium(size: 11.0))
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity)
                        .offset(y: -15)
                    Spacer()
                }
                
            })
            .frame(maxWidth: .infinity)
        }
        .frame(height: 90)
        .padding(20)
        .background(Color.white)
        .cornerRadius(15)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(MeiColor.lightGray, lineWidth: 1)
        )
    }
}
