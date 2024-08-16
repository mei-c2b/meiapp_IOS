//
//  AdditionalInformationPopUpView.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct AdditionalInformationPopUpView: View {
    var actionContinue: ((String) -> (Void))
    
    @State private var textAdditionalInformation: String = ""
    
    var body: some View {
        GeometryReader { geometryReader in
            ZStack {
                VStack {
                    VStack {
                        VStack(spacing: 20) {
                            Text(LocalizedText.additional_information)
                                .font(MeiFontMontserrat.medium(size: 15))
                                .foregroundColor(MeiColor.black)
                                .multilineTextAlignment(.center)
                            VStack(spacing: 6) {
                                TextEditorFieldView(text: $textAdditionalInformation ,placeholder: LocalizedText.please_enter_additional_information___)
                                    .id(Field.additionalInformationField)
                                    .frame(height:110)
                                HStack(spacing: 4){
                                    Image(.iconDeliveryInfo)
                                        .frame(width: 10,height: 10)
                                    Text(LocalizedText.not_mandatory)
                                        .font(MeiFontMontserrat.medium(size: 10))
                                        .foregroundColor(MeiColor.black)
                                    Spacer()
                                }
                            }
                                Button(action: {self.actionContinue(textAdditionalInformation)}) {
                                    Text(LocalizedText._continue.uppercased())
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
            }
            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
            .background(Color.black.opacity(0.5))
        }
    }
}

#Preview {
    AdditionalInformationPopUpView(actionContinue: {_ in })
}
