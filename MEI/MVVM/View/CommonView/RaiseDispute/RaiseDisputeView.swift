//
//  RaiseDisputeView.swift
//  MEI
//
//  Created by Visions  IOS on 05/08/24.
//

import SwiftUI

struct RaiseDisputeView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = RaiseDisputeViewModel()
    @Binding var bookingID: Int
    @Binding var orderBookingNo: String
//    var onSubmit: (() -> Void)?
    
    @State private var selectedReason: String?
    @State private var selectedReasonIndex: Int?
//    @State var selectionReason = [
//           "order not received",
//           "order not matched with order product",
//           "some parts missing",
//           "damaged order product",
//           "other"
//       ]
    
    @State private var isDismiss: Bool = false
    
    var body: some View {
        ZStack {
            VStack {
                raiseDisputeHeader
                raiseDisputeOrderNumber
                raiseDisputeReason
//                if selectedReason != nil && selectedReasonIndex != nil { selectedReasonView }
                Spacer()
                selectedReasonView
                submitBottomButton
            }
            .alert(isPresented: $viewModel.isShowAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                    if isDismiss {
                        self.dismiss()
                    }
                })
            }
            .task {
                viewModel.getBookingDisputeType()
            }
            .navigationBarHidden(true)
            if viewModel.isLoading {
                SpinnerView()
            }
        }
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
            Text(orderBookingNo)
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
        TextFieldDropDownView(title: LocalizedText.reason.localized(),selectionOption: $viewModel.selectionReason, selectedOption: $selectedReason, tag: $selectedReasonIndex)
        .id(Field.reasonField)
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }
    
    var selectedReasonView: some View {
//        Text(selectedReason ?? "")
        Text(LocalizedAlertText.please_add_any_necessary_information_in_order_to_better_solve_this_dispute_You_can_manage_this_via_the_Settings_Dispute_menu.localized())
            .font(MeiFontMontserrat.regular(size: 12.0))
            .foregroundColor(MeiColor.black)
            .frame(maxWidth: .infinity, alignment: .leading)
            .multilineTextAlignment(.leading)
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
        .padding(.horizontal)
        .padding(.bottom, 20)
        .padding(.top, 10)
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
        if selectedReasonIndex == nil {
            viewModel.errorMessage = LocalizedText.please_select_a_reason_for_the_dispute.localized()
            viewModel.isShowAlert = true
        } else {
            viewModel.postRaiseDispute(bookingID: bookingID, reasonID: viewModel.arrDisputeType[selectedReasonIndex!].id) { status in
                isDismiss = true
                if status {
//                    viewModel.errorMessage = LocalizedAlertText.please_add_any_necessary_information_in_order_to_better_solve_this_dispute_You_can_manage_this_via_the_Settings_Dispute_menu.localized()
                    viewModel.isShowAlert = true
                }
            }
        }
    }
}

#Preview {
    RaiseDisputeView(bookingID: .constant(1), orderBookingNo: .constant("123"))
}
