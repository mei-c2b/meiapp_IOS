//
//  RaiseDisputePopUpView.swift
//  MEI
//
//  Created by Visions  IOS on 05/08/24.
//

import SwiftUI

struct RaiseDisputePopUpView: View {
    var actionYes: (() -> (Void))
    var actionNo: (() -> (Void))
    
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
                VStack {
                    VStack {
                        VStack(spacing: 20) {
                            Text(LocalizedText.are_you_sure_you_want_to_raise_the_dispute_.localized())
                                .font(MeiFontMontserrat.medium(size: 15))
                                .foregroundColor(MeiColor.black)
                                .multilineTextAlignment(.center)
                            Text(LocalizedText.do_you_want_to_proceed.localized())
                                .font(MeiFontMontserrat.semiBold(size: 15))
                                .foregroundColor(MeiColor.black)
                                .multilineTextAlignment(.center)
                            HStack(spacing: 15) {
                                Button(action: {self.actionNo()}) {
                                    Text(LocalizedText.no.localized().uppercased())
                                        .font(MeiFontMontserrat.bold(size: 16))
                                        .foregroundColor(MeiColor.black)
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                        .contentShape(Rectangle())
                                }
                                .frame(width: (geometryReader.size.width-95)/2, height: 50)
                                .cornerRadius(7)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 7)
                                        .stroke(MeiColor.black, lineWidth: 1)
                                }
                                Button(action: {self.actionYes()}) {
                                    Text(LocalizedText.yes.localized().uppercased())
                                        .font(MeiFontMontserrat.bold(size: 16))
                                        .foregroundColor(MeiColor.white)
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                        .contentShape(Rectangle())
                                }
                                .frame(width: (geometryReader.size.width-95)/2, height: 50)
                                .background(LinearGradient.buttonGradient)
                                .cornerRadius(7)
                            }
                        }
                        .padding(.all, 20)
                    }
                    .background(MeiColor.white)
                    .cornerRadius(20)
                }
                .padding(.all, 20)
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
            .background(Color.black.opacity(0.5))
        }
    }
}

#Preview {
    RaiseDisputePopUpView(actionYes: {
        
    }, actionNo: {
        
    })
}
