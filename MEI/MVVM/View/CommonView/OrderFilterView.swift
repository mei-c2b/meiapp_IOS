//
//  OrderFilterView.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct OrderFilterView: View {
    @Environment(\.dismiss) var dismiss
    @State var isSelectedID: Int?
    @State private var sortbyOrderStatus: [String] = [
        LocalizedText.all.localized(),
        LocalizedText.pending.localized(),
        LocalizedText.accpeted.localized(),
        LocalizedText.completed.localized(),
        LocalizedText.cancelled.localized()
    ]
    @State var categoryHeight: CGFloat = 60
    @State private var orderNumber: String = ""
    @State private var orderDate: String = ""
    @State private var bookingDate: String = ""
    
    @FocusState var isOrderNumber:Bool
    @FocusState var isOrderDate:Bool
    @FocusState var isBookingDate:Bool
    
    var body: some View {
        GeometryReader { proxy in
            VStack {
                Spacer().frame(height: 27)
                Text(LocalizedText.filter.localized())
                    .font(MeiFontMontserrat.semiBold(size: 16.0))
                    .foregroundColor(MeiColor.black)
                Spacer().frame(height: 15)
                Divider()
                ScrollView {
                    VStack(spacing: 20.0) {
                        Spacer().frame(height: 26)
                        filterByOrderStatus
                        filterByOrderNumberAndDate
                        Spacer()
                    }
                }
                filterByApplyBottomButton
            }
            .onAppear {
                isSelectedID = 0
            }
        }
    }
    
    var filterByOrderStatus: some View {
        VStack(alignment:.leading,spacing:10) {
            Text(LocalizedText.order_status.localized())
                .font(MeiFontMontserrat.semiBold(size: 14.0))
                .foregroundColor(MeiColor.black)
            GeometryReader { gr in
                FlexibleView(availableWidth: gr.size.width, data: sortbyOrderStatus, spacing: 10, alignment: .leading) { element in
                    HStack(spacing: 0) {
                        Text(element)
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
//                            .padding(.horizontal, 9)
                            .padding(.horizontal, 20)
//                            .padding(.vertical, 5)
                            .padding(.vertical, 12)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(isSelectedID == element.hashValue ? MeiColor.red : MeiColor.lightGray,lineWidth: 1.0)
                            }
                            .onTapGesture {
                                isSelectedID = element.hashValue
                            }
                    }
                    .fixedSize()
                    
                }.readSize { size in
                    print(size.height)
                    categoryHeight = size.height
                }
            }
            .frame(height: categoryHeight)
        }
        .padding(.horizontal,20)
    }
    
    var filterByOrderNumberAndDate: some View {
        VStack(spacing: 20.0) {
            TextFieldWithIconButtons(
                titleFont: MeiFontMontserrat.semiBold(size: 14.0),
                title: LocalizedText.order_number.localized(),
                text: $orderNumber,
                placeholder: LocalizedText.order_number___.localized(),
                onRightButtonTap: {
                    print("Show password toggle button")
                }, focusedField: isOrderNumber
            )
            HStack(spacing: 20.0) {
                TextFieldWithIconButtons(
                    titleFont: MeiFontMontserrat.semiBold(size: 14.0),
                    title: LocalizedText.order_date.localized(),
                    text: $orderDate,
                    placeholder: LocalizedText.select_date___.localized(),
                    rightButtonIcon: Image(.iconCalenderCircircle),
                    frameRightButtonIcon: CGSize(width: 28, height:28),
                    onRightButtonTap: {
                        print("Show password toggle button")
                    }, focusedField: isOrderDate
                )
                TextFieldWithIconButtons(
                    titleFont: MeiFontMontserrat.semiBold(size: 14.0),
                    title: LocalizedText.booking_date.localized(),
                    text: $bookingDate,
                    placeholder: LocalizedText.enter_password___.localized(),
                    rightButtonIcon: Image(.iconCalenderCircircle),
                    frameRightButtonIcon: CGSize(width: 28, height:28),
                    onRightButtonTap: {
                        print("Show password toggle button")
                    }, focusedField: isBookingDate
                )
            }
        }
        .padding(.horizontal,20)
    }
    
    var filterByApplyBottomButton: some View {
            Button {
                actionApplyButton()
            } label: {
                Text(LocalizedText.apply.localized().uppercased())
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
    
    //MARK: Acition
    func actionApplyButton() {
        //apply
        debugPrint("action apply button")
        self.dismiss()
    }
}

#Preview {
    OrderFilterView()
}
