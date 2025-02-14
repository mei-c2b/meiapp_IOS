//
//  RegulaVerificationPopUpView.swift
//  MEI
//
//  Created by Visions  IOS on 14/02/25.
//

import SwiftUI

struct RegulaVerificationPopUpView: View {
    var actionYes: (() -> (Void))
    var actionNo: (() -> (Void))
    
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
                VStack {
                    VStack {
                        VStack(spacing: 30) {
                            Text(LocalizedText.regula_instruction_Title.localized())
                                .font(MeiFontMontserrat.semiBold(size: 16))
                                .foregroundColor(MeiColor.black)
                                .multilineTextAlignment(.center)
//                            Text(LocalizedText.regula_instruction_all.localized())
//                                .font(MeiFontMontserrat.medium(size: 14))
//                                .foregroundColor(MeiColor.black)
//                                .multilineTextAlignment(.leading)
//                                .frame(alignment: .leading)
                            VStack(alignment: .leading, spacing: 20.0) {
                                Text(LocalizedText.regula_instruction1.localized())
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .multilineTextAlignment(.leading)
                                    .frame(alignment: .leading)
                                Text(LocalizedText.regula_instruction2.localized())
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .multilineTextAlignment(.leading)
                                    .frame(alignment: .leading)
                                Text(LocalizedText.regula_instruction3.localized())
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .multilineTextAlignment(.leading)
                                    .frame(alignment: .leading)
                                Text(LocalizedText.regula_instruction4.localized())
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .multilineTextAlignment(.leading)
                                    .frame(alignment: .leading)
                                Text(LocalizedText.regula_instruction5.localized())
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .multilineTextAlignment(.leading)
                                    .frame(alignment: .leading)
                            }
                          
                            HStack(spacing: 15) {
                                Button(action: {self.actionNo()}) {
                                    Text(LocalizedText.cancel.localized().uppercased())
                                        .font(MeiFontMontserrat.bold(size: 16))
                                        .foregroundColor(MeiColor.black)
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                        .contentShape(Rectangle())
                                }
                                .contentShape(Rectangle())
                                .frame(width: (geometryReader.size.width-95)/2, height: 50)
                                .cornerRadius(7)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 7)
                                        .stroke(MeiColor.black, lineWidth: 1)
                                }
                                Button(action: {self.actionYes()}) {
                                    Text(LocalizedText.start.localized().uppercased())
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
                        .padding(.horizontal, 20)
                        .padding(.vertical, 30)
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

