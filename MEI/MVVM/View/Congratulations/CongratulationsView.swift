//
//  CongratulationsView.swift
//  MEI
//
//  Created by Visions  IOS on 30/07/24.
//

import SwiftUI

struct CongratulationsView: View {
    
    @State private var isActiveDashboardView: Bool = false
    
    var body: some View {
        VStack {
            NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView) {
                EmptyView()
            }
            Spacer().frame(height: 88)
            HStack {
                Image(.placeholderCongratulations)
                    .aspectRatio(contentMode: .fit)
            }
            .frame(height: 176)
            Spacer().frame(height: 86)
            Text(LocalizedText.congratulations_.localized())
                .font(MeiFontMontserrat.bold(size: 27))
                .foregroundColor(MeiColor.black)
            Spacer().frame(height: 16)
            Text(LocalizedText.your_order_id_has_been_placed__.localized())
                .font(MeiFontMontserrat.medium(size: 17))
                .foregroundColor(MeiColor.gray)
            Spacer()
            doneBottomButton
        }
        .navigationBarHidden(true)
    }
    
    var doneBottomButton: some View {
        Button {
            actionDoneButton()
        } label: {
            Text(LocalizedText.done.localized().uppercased())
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
    
    func actionDoneButton() {
        //navigate to
        print("action done button")
        self.isActiveDashboardView = true
    }
}

#Preview {
    CongratulationsView()
}
