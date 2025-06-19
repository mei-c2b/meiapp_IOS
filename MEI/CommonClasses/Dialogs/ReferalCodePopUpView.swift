//
//  ReferalCodePopUpView.swift
//  MEI
//
//  Created by Visions  IOS on 06/05/25.
//

import SwiftUI

struct ReferalCodePopUpView: View {
    @Binding var referalCode: String
    @State private var code: String = ""
    var actionApply: ((String) -> (Void))
    var actionCancel: (() -> (Void))
    @FocusState private var referalCodeIsFocused: Bool
    
    @State private var textAdditionalInformation: String = ""
    
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
                VStack {
                    VStack {
                        VStack(spacing: 20) {
                            HStack {
                                Image("referral_code")
                                    .frame(width: 24, height: 18)
                                Text(LocalizedText.referral_code.localized())
                                    .font(MeiFontMontserrat.medium(size: 15))
                                    .foregroundColor(MeiColor.black)
                                    .multilineTextAlignment(.center)
                                Spacer()
                                Button(action: {
                                    self.referalCodeIsFocused = false
                                    self.actionCancel()
                                }) {
                                    Image("icon_close2")
                                        .renderingMode(.template)
                                        .tint(MeiColor.red)
                                        .frame(width: 24, height: 18)
                                }
                            }
                            
                            
                            HStack(spacing: 14.0) {
                                TextField(LocalizedText.enter_your_code.localized(), text: $code, onEditingChanged: { (editingChanged) in
                                    
                                })
                                .textContentType(.emailAddress)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .keyboardType(.emailAddress)
                                .focused($referalCodeIsFocused)
                            }
                            .padding(.horizontal, 14.0)
                            .frame(height: 48.0)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                                    .padding(.all, 1)
                            )
                            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
                            .padding(.bottom,20)
                            
                            Button(action: {
                                self.referalCodeIsFocused = false
                                self.referalCode = code
                                self.actionApply(referalCode)
                            }) {
                                    Text(LocalizedText.apply.localized().uppercased())
                                        .font(MeiFontMontserrat.bold(size: 16))
                                        .foregroundColor(MeiColor.white)
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                        .contentShape(Rectangle())
                                }
                                .frame(width:(geometryReader.size.width-80),height: 50)
                                .background(LinearGradient.buttonGradient)
                                .cornerRadius(7)
                            
                        }
                        .padding(.all, 20)
                    }
                    .background(MeiColor.white)
                    .cornerRadius(20)
                }
                .padding(.all, 20)
                .onTapGesture {}
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
            .background(Color.black.opacity(0.5))
        }
    }
}

//#Preview {
//    ReferalCodePopUpView()
//}
