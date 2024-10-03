//
//  RaiseDisputeView.swift
//  MEI
//
//  Created by Visions  IOS on 05/08/24.
//

import SwiftUI

struct RaiseDisputeView: View {
    @Environment(\.dismiss) var dismiss
    var onSubmit: (() -> Void)?
    
    @State private var selectedReason: String?
    @State private var selectedReasonIndex: Int?
    @State var selectionReason = [
           "order not received",
           "order not matched with order product",
           "some parts missing",
           "damaged order product",
           "other"
       ]
    
    var body: some View {
        VStack {
            raiseDisputeHeader
            raiseDisputeOrderNumber
            raiseDisputeReason
            Spacer()
            submitBottomButton
        }
        .navigationBarHidden(true)
    }
    
    var raiseDisputeHeader: some View {
        VStack(spacing:0) {
            HStack(spacing:0) {
                Button(action: { actionBackButton() }) {
                    Image(.iconBack)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6,height: 11)
                }
                .frame(width: 20,height: 20)
                Text(LocalizedText.raise_dispute.localized())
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
    
    var raiseDisputeOrderNumber: some View {
        HStack {
            Text(LocalizedText.order_number_colon.localized())
                .font(MeiFontMontserrat.bold(size: 13.0))
                .foregroundColor(MeiColor.black)
            Spacer()
            Text("#307-002-123")
                .font(MeiFontMontserrat.medium(size: 13.0))
                .foregroundColor(MeiColor.gray)
        }
        .padding(.horizontal, 20)
        .padding(.top, 10)
    }
    
    var raiseDisputeReason: some View {
//        VStack(spacing: 6.0) {
//            HStack {
//                Text(LocalizedText.reason.localized())
//                    .font(MeiFontMontserrat.bold(size: 15.0))
//                    .padding(.top, 20)
//                Spacer()
//            }
//            DropDownPicker(selection: $selectedReason, options: selectionReason, maxWidth: .infinity, maxHeight: 48)
//            .frame(maxWidth: .infinity)
//        }
        TextFieldDropDownView(title: LocalizedText.reason.localized(),selectionOption: $selectionReason, selectedOption: $selectedReason, tag: $selectedReasonIndex)
        .id(Field.reasonField)
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }
    
    var submitBottomButton: some View {
        Button { actionSubmitButton() } label: {
            Text(LocalizedText.submit.localized().uppercased())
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
    
    func actionSubmitButton() {
        //navigate to previous open screen
        print("action submit button")
        self.onSubmit?()
        self.dismiss()
    }
}

#Preview {
    RaiseDisputeView(onSubmit: {
        
    })
}
