//
//  SortbyViewSecond.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct SortbyViewSecond: View {
    
    @State var isSelectedID: Int?
    @State private var sortbyOrderStatus: [String] = [
        LocalizedText.all,
        LocalizedText.pending,
        LocalizedText.accpeted,
        LocalizedText.rejected,
        LocalizedText.canceled
    ]
    @State var categoryHeight: CGFloat = 60
    
    var body: some View {
        GeometryReader { proxy in
            VStack {
                Spacer().frame(height: 27)
                Text(LocalizedText.sort_by)
                    .font(MeiFontMontserrat.semiBold(size: 16.0))
                    .foregroundColor(MeiColor.black)
                Spacer().frame(height: 15)
                Divider()
                ScrollView {
                    VStack {
                        Spacer().frame(height: 26)
                        sortByOrderStatus()
                        Spacer()
                    }
                }
            }
        }
    }
    
    func sortByOrderStatus() -> some View {
        VStack(alignment:.leading,spacing:10) {
            Text(LocalizedText.order_status)
                .font(MeiFontMontserrat.semiBold(size: 14.0))
                .foregroundColor(MeiColor.black)
            GeometryReader { gr in
                FlexibleView(availableWidth: gr.size.width, data: sortbyOrderStatus, spacing: 10, alignment: .leading) { element in
                    HStack(spacing: 0) {
                        Text(element)
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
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
            Spacer().frame(height: 20)
        }
        .padding(.horizontal,20)
    }
}

#Preview {
    SortbyViewSecond()
}
