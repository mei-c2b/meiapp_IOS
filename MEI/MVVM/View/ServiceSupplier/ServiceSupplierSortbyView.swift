//
//  ServiceSupplierSortbyView.swift
//  MEI
//
//  Created by Visions  IOS on 14/08/24.
//

import SwiftUI

struct ServiceSupplierSortbyView: View {
    
    @State private var sortbyPrice: [String] = [
        LocalizedText.lowest_to_hight.localized(),
        LocalizedText.hight_to_lowest.localized()
    ]
    @State var byPriceHeight: CGFloat = 60
    
    @State private var sortbyDistance: [String] = [
        LocalizedText.closest_to_furthest.localized(),
        LocalizedText.furthest_to_closest.localized()
    ]
    @State var byDistanceHeight: CGFloat = 60
    
    @State private var sortbyRating: [String] = [
        LocalizedText.low_to_high.localized(),
        LocalizedText.high_to_low.localized()
    ]
    @State var byRatingHeight: CGFloat = 60
    
    @State private var sortbyName: [String] = [
        LocalizedText.a_to_z.localized(),
        LocalizedText.z_to_a.localized()
    ]
    @State var byNameHeight: CGFloat = 60
    
    
  
    
    @State var isSelectedItemID: String?
    @State var isSelectedID: Int?
    
    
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
                                        .stroke(isSelectedItemID == element ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedItemID = element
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
                                        .stroke(isSelectedItemID == element ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedItemID = element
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
                                        .stroke(isSelectedItemID == element ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedItemID = element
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
                                        .stroke(isSelectedItemID == element ? MeiColor.red :
                                                    MeiColor.lightGray,lineWidth: 1.0)
                                }.onTapGesture {
                                    isSelectedItemID = element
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
    
   
    
}

#Preview {
    ServiceSupplierSortbyView()
}
