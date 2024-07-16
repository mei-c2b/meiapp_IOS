//
//  SortbyView.swift
//  MEI
//
//  Created by Visions  IOS on 15/07/24.
//

import SwiftUI

struct SortbyView: View {
    
    @State private var sortbyOrderNo: [String] = [
        LocalizedText.hight_to_lowest,
        LocalizedText.lowest_to_hight
    ]
    @State private var sortbyOrderStatus: [String] = [
        LocalizedText.a_to_z,
        LocalizedText.z_to_a
    ]
    @State private var sortbyCreationDate: [String] = [
        LocalizedText.oldest_to_newest,
        LocalizedText.newest_to_oldest
    ]
    @State private var sortbyBookingDate: [String] = [
        LocalizedText.oldest_to_newest,
        LocalizedText.newest_to_oldest
    ]
    @State private var sortbyCustomerName: [String] = [
        LocalizedText.a_to_z,
        LocalizedText.z_to_a
    ]
    @State private var sortbyAmount: [String] = [
        LocalizedText.hight_to_lowest,
        LocalizedText.lowest_to_hight
    ]
    
    var body: some View {
        GeometryReader { proxy in
            VStack {
                    Spacer().frame(height: 27)
                    Text(LocalizedText.sort_by)
                        .font(MeiFontMontserrat.semiBold(size: 16.0))
                        .foregroundColor(MeiColor.black)
                    Spacer().frame(height: 15)
                    Divider()
                    Spacer().frame(height: 26)
//                    sort(by: LocalizedText.order_number, array: sortbyOrderNo)
//                    sort(by: LocalizedText.order_status, array: sortbyOrderStatus)
//                    sort(by: LocalizedText.creation_date, array: sortbyCreationDate)
//                    sort(by: LocalizedText.booking_date, array: sortbyBookingDate)
//                    sort(by: LocalizedText.customer_name, array: sortbyCustomerName)
//                    sort(by: LocalizedText.amount, array: sortbyAmount)
                
//                HStack {
//                    LazyVGrid(columns: [GridItem()]) {  // 1
//                        HStack {
//                            Text(sortbyOrderNo[0])
//                                .font(MeiFontMontserrat.medium(size: 13.0))
//                                .foregroundColor(MeiColor.gray)
//                                .padding(.horizontal, 9)
//                                .padding(.vertical, 5)
//                                .overlay {
//                                    RoundedRectangle(cornerRadius: 4.0)
//                                        .stroke(MeiColor.lightGray,lineWidth: 1.0)
//                                }
//                            Text(sortbyOrderNo[1])
//                                .font(MeiFontMontserrat.medium(size: 13.0))
//                                .foregroundColor(MeiColor.gray)
//                                .padding(.horizontal, 9)
//                                .padding(.vertical, 5)
//                                .overlay {
//                                    RoundedRectangle(cornerRadius: 4.0)
//                                        .stroke(MeiColor.lightGray,lineWidth: 1.0)
//                                }
//                            Text(sortbyOrderNo[0])
//                                .font(MeiFontMontserrat.medium(size: 13.0))
//                                .foregroundColor(MeiColor.gray)
//                                .padding(.horizontal, 9)
//                                .padding(.vertical, 5)
//                                .overlay {
//                                    RoundedRectangle(cornerRadius: 4.0)
//                                        .stroke(MeiColor.lightGray,lineWidth: 1.0)
//                                }
//                            Text(sortbyOrderNo[1])
//                                .font(MeiFontMontserrat.medium(size: 13.0))
//                                .foregroundColor(MeiColor.gray)
//                                .padding(.horizontal, 9)
//                                .padding(.vertical, 5)
//                                .overlay {
//                                    RoundedRectangle(cornerRadius: 4.0)
//                                        .stroke(MeiColor.lightGray,lineWidth: 1.0)
//                                }
//                            Spacer()
//                        }
//                        .padding(.horizontal, 20)
//                  }
//                  Spacer()
//                }

                
                
                sortoptions()
                  Spacer()
            }
        }
    }
    
    func sortoptions() -> some View {
        return VStack {
            VStack(spacing:10) {
                    HStack {
                        Text(LocalizedText.order_number)
                            .font(MeiFontMontserrat.semiBold(size: 14.0))
                            .foregroundColor(MeiColor.black)
                            .padding(.horizontal,20)
                        Spacer()
                    }
                    HStack {
                        Text(sortbyOrderNo[0])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Text(sortbyOrderNo[1])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            VStack(spacing:10) {
                    HStack {
                        Text(LocalizedText.order_status)
                            .font(MeiFontMontserrat.semiBold(size: 14.0))
                            .foregroundColor(MeiColor.black)
                            .padding(.horizontal,20)
                        Spacer()
                    }
                    HStack {
                        Text(sortbyOrderStatus[0])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Text(sortbyOrderStatus[1])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            VStack(spacing:10) {
                    HStack {
                        Text(LocalizedText.creation_date)
                            .font(MeiFontMontserrat.semiBold(size: 14.0))
                            .foregroundColor(MeiColor.black)
                            .padding(.horizontal,20)
                        Spacer()
                    }
                    HStack {
                        Text(sortbyCreationDate[0])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Text(sortbyCreationDate[1])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            VStack(spacing:10) {
                    HStack {
                        Text(LocalizedText.booking_date)
                            .font(MeiFontMontserrat.semiBold(size: 14.0))
                            .foregroundColor(MeiColor.black)
                            .padding(.horizontal,20)
                        Spacer()
                    }
                    HStack {
                        Text(sortbyBookingDate[0])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Text(sortbyBookingDate[1])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            VStack(spacing:10) {
                    HStack {
                        Text(LocalizedText.customer_name)
                            .font(MeiFontMontserrat.semiBold(size: 14.0))
                            .foregroundColor(MeiColor.black)
                            .padding(.horizontal,20)
                        Spacer()
                    }
                    HStack {
                        Text(sortbyCustomerName[0])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Text(sortbyCustomerName[1])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            VStack(spacing:10) {
                    HStack {
                        Text(LocalizedText.amount)
                            .font(MeiFontMontserrat.semiBold(size: 14.0))
                            .foregroundColor(MeiColor.black)
                            .padding(.horizontal,20)
                        Spacer()
                    }
                    HStack {
                        Text(sortbyOrderNo[0])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Text(sortbyOrderNo[1])
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
        }
    }
    
    
    func sort(by title: String, array items: [String])-> some View {
        return VStack {
            HStack {
                Text(title)
                    .font(MeiFontMontserrat.semiBold(size: 14.0))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal,20)
                Spacer()
            }
            LazyVGrid(columns:  [GridItem(.adaptive(minimum: 20))], spacing: 14.0)  {
                ForEach(items, id: \.self) { item in
                    GeometryReader { geometry in
                        Text(item)
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(MeiColor.gray)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .overlay {
                                RoundedRectangle(cornerRadius: 4.0)
                                    .stroke(MeiColor.lightGray,lineWidth: 1.0)
                            }
                            .frame(width: geometry.size.width)
                    }
                    
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
    }
}

#Preview {
    SortbyView()
}
