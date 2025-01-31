//
//  OrderFilterView.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct OrderFilterView: View {
    
    @Environment(\.dismiss) var dismiss
    @State var isSelectedID: String?
    @State private var sortbyOrderStatus: [String] = [
        OrderStatus.all.text,
        OrderStatus.pending.text,
        OrderStatus.cancelled.text,
        OrderStatus.confirmed.text,
        OrderStatus.accpeted.text,
//        OrderStatus.userCompleted.text,
        OrderStatus.complete.text,
        OrderStatus.supplierCompleted.text,
        OrderStatus.uncomplete.text,
        OrderStatus.uncompleteClosed.text,
        OrderStatus.dispute.text,
        OrderStatus.completeClosed.text,
        OrderStatus.paymentPending.text
    ]
    @State var categoryHeight: CGFloat = 60
    @State var orderNumber: String = ""
    @FocusState var isOrderNumber:Bool
    @FocusState var isOrderDate:Bool
    @FocusState var isBookingDate:Bool
    @State private var selectedOrderDate: Date = Date()
    @State var orderDate: Date?
    @State private var orderDateString: String = ""
    @State private var selectedBookingDate: Date = Date()
    @State var bookingDate: Date?
    @State private var bookingDateString: String = ""
    
    @State var isStopOrderUpdateDate : Bool = false
    @State var isStopBookingUpdateDate : Bool = false
    
    var callbackOrderFilter: ((OrderStatus?,String?,Date?,Date?)->Void)? = nil
    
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
                        Spacer().frame(height: 0) //26.0
                        filterByOrderStatus
                        filterByOrderNumberAndDate
                        Spacer()
                    }
                }
                orderFilterBottomView
            }
            .onAppear {
                if let book: Date = bookingDate {
                    selectedBookingDate = book
                    bookingDateString = dateToString(book, formate: DateFormate.ddslashMMslashyy)
                }
                if let order: Date = orderDate {
                    selectedOrderDate = order
                    orderDateString = dateToString(order, formate: DateFormate.ddslashMMslashyy)
                }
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
                                RoundedRectangle(cornerRadius: 8.0)
                                    .stroke(isSelectedID == element ? MeiColor.red : MeiColor.lightGray,lineWidth: 1.0)
                            }
                            .onTapGesture {
                                isSelectedID = element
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
                ZStack{
                    Rectangle().fill(.clear).overlay {
                        HStack {
                            Rectangle()
                                .fill(.clear)
                                .frame(width: 50)
                        DatePicker(LocalizedText.select_date___.localized(),
                                   selection: $selectedOrderDate,
//                                   in: Date()...,
                                   displayedComponents: [.date]
                                   
                        )
                        .datePickerStyle(.compact)
                        .environment(\.locale, .init(identifier: "en_GB"))
                        .padding(.trailing,18)
                        .onChange(of: selectedOrderDate) { newValue in
                            if isStopOrderUpdateDate == false {
                                orderDate = newValue
                                orderDateString = dateToString(newValue, formate: DateFormate.dd_MMM_yy)
                            }
                            isStopOrderUpdateDate = false
                        }
                        }
                        .padding(.top, 23)
                    }
                    TextFieldWithIconButtons(
                        titleFont: MeiFontMontserrat.semiBold(size: 14.0),
                        title: LocalizedText.order_date.localized(),
                        text: $orderDateString,
                        placeholder: LocalizedText.select_date___.localized(),
                        rightButtonIcon: Image(.iconCalenderCircircle),
                        frameRightButtonIcon: CGSize(width: 28, height:28),
                        onRightButtonTap: {
                        }, focusedField: isOrderDate
                    )
                    .background(.white)
                    .allowsHitTesting(false)
                }
                ZStack {
                    Rectangle().fill(.clear).overlay {
                        HStack {
                            Rectangle()
                                .fill(.clear)
                                .frame(width: 50)
                            DatePicker(LocalizedText.select_date___.localized(),
                                       selection: $selectedBookingDate,
//                                       in: Date()...,
                                       displayedComponents: [.date]
                                       
                            )
                            .datePickerStyle(.compact)
                            .environment(\.locale, .init(identifier: "en_GB"))
                            .padding(.trailing,18)
                            .onChange(of: selectedBookingDate) { newValue in
                                if isStopBookingUpdateDate == false {
                                    bookingDate = newValue
                                    bookingDateString = dateToString(newValue, formate: DateFormate.dd_MMM_yy)
                                }
                                isStopBookingUpdateDate = false
                            }
                        }
                        .padding(.top, 23)
                    }
                    TextFieldWithIconButtons(
                        titleFont: MeiFontMontserrat.semiBold(size: 14.0),
                        title: LocalizedText.booking_date.localized(),
                        text: $bookingDateString,
                        placeholder: LocalizedText.select_date___.localized(),
                        rightButtonIcon: Image(.iconCalenderCircircle),
                        frameRightButtonIcon: CGSize(width: 28, height:28),
                        onRightButtonTap: {
                        }, focusedField: isBookingDate
                    )
                    .background(.white)
                    .allowsHitTesting(false)
                }
            }
        }
        .padding(.horizontal,20)
    }
    
    var orderFilterBottomView: some View {
        HStack(spacing: 20.0) {
            Button(action: {actionResetButton()}) {
                Text(LocalizedText.reset.localized().uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(MeiColor.gray)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
//            .frame(maxWidth: .infinity)
//            .frame(height: 50)
//            .overlay {
//                RoundedRectangle(cornerRadius: 7.0)
//                    .stroke(MeiColor.black,lineWidth: 1)
//            }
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
        }
            .padding(20.0)
    }
    
    //MARK: Acition
    func actionApplyButton() {
        //apply
        debugPrint("order filter: action apply button")
        let orderStatus = convertToOrderStatus(isSelectedID ?? "")
        callbackOrderFilter?(orderStatus,orderNumber,orderDate,bookingDate)
        self.dismiss()
    }
    func actionResetButton() {
        //apply
        debugPrint("order filter: action reset button")
//

//        &sort_by=&sort_order=&
//        order_number=Completed
//        order_date=

        orderDate = nil
        bookingDate = nil
        orderNumber = ""
        isSelectedID = ""
        bookingDateString = ""
        orderDateString = ""
        isStopOrderUpdateDate = true
        selectedOrderDate = Date()
        isStopBookingUpdateDate = true
        selectedBookingDate = Date()
        let orderStatus = convertToOrderStatus(isSelectedID ?? "")
        callbackOrderFilter?(orderStatus,orderNumber,orderDate,bookingDate)
        self.dismiss()
    }
}

#Preview {
    OrderFilterView()
}
