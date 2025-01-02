//
//  ReceivedOrdersSortbyView.swift
//  MEI
//
//  Created by Visions  IOS on 14/08/24.
//

import SwiftUI

struct ReceivedOrdersSortbyView: View {
    
    @Environment(\.dismiss) var dismiss
    @State private var sortbyOrderNumber: [String] = [
        SortOrder.lowestToHighest.text,
        SortOrder.hightToLowest.text
    ]
    @State var byOrderNumberHeight: CGFloat = 60
    
    @State private var sortbyStatus: [String] = [
        SortOrder.aToZ.text,
        SortOrder.zToA.text
    ]
    @State var byStatusHeight: CGFloat = 60
    
    @State private var sortbyOrderDate: [String] = [
        SortOrder.oldestToNewest.text,
        SortOrder.newestToOldest.text
    ]
    @State var byOrderDateHeight: CGFloat = 60
    
    
    @State private var sortbyBookingDate: [String] = [
        SortOrder.oldestToNewest.text,
        SortOrder.newestToOldest.text
    ]
    @State var byBookingDateHeight: CGFloat = 60
    
    @State private var sortbyCustomerName: [String] = [
        SortOrder.aToZ.text,
        SortOrder.zToA.text
    ]
    @State var byCustomerNameHeight: CGFloat = 60
    
    @State private var sortbyAmount: [String] = [
        SortOrder.lowestToHighest.text,
        SortOrder.hightToLowest.text
    ]
    @State var byAmountHeight: CGFloat = 60
  
    
    @State var isSelectedSortBy: SortBy?
    @State var isSelectedItemID: String?
//    @State var isSelectedID: Int?
    
    var callbackReceivedOrdersSort: ((SortBy?, SortOrder?)->Void)? = nil
    
    var body: some View {
        GeometryReader { proxy in
            VStack {
                Spacer().frame(height: 27)
                Text(LocalizedText.sort_by.localized())
                    .font(MeiFontMontserrat.bold(size: 16.0))
                    .foregroundColor(MeiColor.black)
                Spacer().frame(height: 15)
                Divider()
                if #available(iOS 16.4, *) {
                    ScrollView {
                        allSortBy
                    }
                    .scrollBounceBehavior(.basedOnSize)
                } else {
                    ScrollView {
                        allSortBy
                    }
                }
//                HStack(spacing: 20.0) { //before use
//                    sortByResetBottomButton
//                    sortByApplyBottomButton
//                }
//                .padding(20.0)
            }
        }
    }
    
    var allSortBy: some View {
        VStack(spacing:20) {
            Spacer().frame(height: 2)
            byOrderNumber
            byStatus
            byOrderDate
            byBookingDate
            byCustomerName
            byAmount
        }
    }
    
    var byOrderNumber: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.order_number.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyOrderNumber, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .orderNumber) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = SortBy.orderNumber
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byOrderNumberHeight = size.height
                    }
                    .frame(height: byOrderNumberHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byOrderNumberHeight + 24)
        
    }
    
    var byStatus: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.order_status.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyStatus, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .orderStatus) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = SortBy.orderStatus
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byStatusHeight = size.height
                    }
                    .frame(height: byStatusHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byStatusHeight + 24)
    }
    
    var byOrderDate: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.order_date.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyOrderDate, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .orderDate) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = SortBy.orderDate
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byOrderDateHeight = size.height
                    }
                    .frame(height: byOrderDateHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byOrderDateHeight + 24)
    }
    
    var byBookingDate: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.booking_date.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyBookingDate, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .bookingDate) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = SortBy.bookingDate
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byBookingDateHeight = size.height
                    }
                    .frame(height: byBookingDateHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byBookingDateHeight + 24)
    }
    
    var byCustomerName: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.customer_name.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyCustomerName, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .customerName) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = SortBy.customerName
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byCustomerNameHeight = size.height
                    }
                    .frame(height: byCustomerNameHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byCustomerNameHeight + 24)
    }
    
    var byAmount: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.amount.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyAmount, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .amount) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = SortBy.amount
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byAmountHeight = size.height
                    }
                    .frame(height: byAmountHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byAmountHeight + 24)
    }
    
    var sortByApplyBottomButton: some View {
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
//            .padding(20.0)
    }
    
    var sortByResetBottomButton: some View {
        Button(action: {actionResetButton()}) {
            Text(LocalizedText.reset.localized().uppercased())
                .font(MeiFontMontserrat.extraBold(size: 16.0))
                .foregroundColor(MeiColor.black)
                .frame(maxWidth: .infinity)
                .contentShape(Rectangle())
        }
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .overlay {
            RoundedRectangle(cornerRadius: 7.0)
                .stroke(MeiColor.black,lineWidth: 1)
        }
    }
    
    //MARK: Acition
    func actionApplyButton() {
        //apply
        debugPrint("received order sortby: action apply button")
        let sorby = isSelectedSortBy
        let sortorder = convertToSortOrder(isSelectedItemID ?? "")
        callbackReceivedOrdersSort?(sorby, sortorder)
        self.dismiss()
    }
    
    func actionResetButton() {
        //apply
        debugPrint("received order sortby: action apply button")
        isSelectedSortBy = nil
        isSelectedItemID = nil
    }
    
}

#Preview {
    ReceivedOrdersSortbyView()
}
