//
//  ServiceSupplierSortbyView.swift
//  MEI
//
//  Created by Visions  IOS on 14/08/24.
//

import SwiftUI

struct ServiceSupplierSortbyView: View {
    @Environment(\.dismiss) var dismiss
    @State private var sortbyPrice: [String] = [
        SortOrder.lowestToHighest.text,
        SortOrder.hightToLowest.text
    ]
    @State var byPriceHeight: CGFloat = 60
    
    @State private var sortbyDistance: [String] = [
        SortOrder.closest_to_furthest.text,
        SortOrder.furthest_to_closest.text
    ]
    @State var byDistanceHeight: CGFloat = 60
    
    @State private var sortbyRating: [String] = [
        SortOrder.lowToHigh.text,
        SortOrder.highToLow.text
    ]
    @State var byRatingHeight: CGFloat = 60
    
    @State private var sortbyName: [String] = [
        SortOrder.aToZ.text,
        SortOrder.zToA.text
    ]
    @State var byNameHeight: CGFloat = 60
    
    @State var isSelectedSortBy: SortBy?
    @State var isSelectedItemID: String?
    
    var callbackServiceSupplierSort: ((SortBy?, SortOrder?)->Void)? = nil
    
    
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
//                HStack(spacing: 20.0) {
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
            byPrice
            byDistance
            byRating
            byName
        }
    }
    
    var byPrice: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.price.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyPrice, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 4.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .price) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = .price
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byPriceHeight = size.height
                    }
                    .frame(height: byPriceHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byPriceHeight + 24)
        
    }
    
    var byDistance: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.distance.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyDistance, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 4.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .distance) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = .distance
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byDistanceHeight = size.height
                    }
                    .frame(height: byDistanceHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byDistanceHeight + 24)
    }
    
    var byRating: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.rating.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyRating, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 4.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .rating) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = .rating
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byRatingHeight = size.height
                    }
                    .frame(height: byRatingHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byRatingHeight + 24)
    }
    
    var byName: some View {
        VStack(spacing:10) {
            HStack {
                Text(LocalizedText.name.localized())
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            GeometryReader { geometryReader in
                    FlexibleView(availableWidth: geometryReader.size.width, data: sortbyName, spacing: 15, alignment: .leading) { element in
                        HStack(spacing: 0) {
                            Text(element)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(MeiColor.gray)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 10)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 4.0)
                                        .stroke((isSelectedItemID == element && isSelectedSortBy == .name) ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedSortBy = .name
                                    isSelectedItemID = element
                                    actionApplyButton()
                                }
                        }
                        .fixedSize()
                            
                    }.readSize { size in
                        print(size.height)
                        byNameHeight = size.height
                    }
                    .frame(height: byNameHeight)
            }
            .padding(.horizontal, 20)
        }
        .frame(height: byNameHeight + 24)
    }
    
//    var sortByApplyBottomButton: some View {
//            Button {
//                actionApplyButton()
//            } label: {
//                Text(LocalizedText.apply.localized().uppercased())
//                    .font(MeiFontMontserrat.extraBold(size: 16.0))
//                    .foregroundColor(MeiColor.white)
//                    .frame(maxWidth: .infinity)
//                    .contentShape(Rectangle())
//            }
//            .frame(maxWidth: .infinity)
//            .frame(height: 50)
//            .background(LinearGradient.buttonGradient)
//            .clipShape(RoundedRectangle(cornerRadius: 7.0))
//    }
//    
//    var sortByResetBottomButton: some View {
//        Button(action: {actionResetButton()}) {
//            Text(LocalizedText.reset.localized().uppercased())
//                .font(MeiFontMontserrat.extraBold(size: 16.0))
//                .foregroundColor(MeiColor.black)
//                .frame(maxWidth: .infinity)
//                .contentShape(Rectangle())
//        }
//        .frame(maxWidth: .infinity)
//        .frame(height: 50)
//        .overlay {
//            RoundedRectangle(cornerRadius: 7.0)
//                .stroke(MeiColor.black,lineWidth: 1)
//        }
//    }
    
//    //MARK: Acition
    func actionApplyButton() {
        //apply
        debugPrint("service supplier sortby: action apply button")
        let sorby = isSelectedSortBy
        let sortorder = convertToSortOrder(isSelectedItemID ?? "")
        callbackServiceSupplierSort?(sorby, sortorder)
        self.dismiss()
    }
//    
//    func actionResetButton() {
//        //apply
//        debugPrint("service supplier sortby: action reset button")
//        isSelectedSortBy = nil
//        isSelectedItemID = nil
//    }
    
   
    
}

#Preview {
    ServiceSupplierSortbyView()
}
