//
//  SortbyView.swift
//  MEI
//
//  Created by Visions  IOS on 15/07/24.
//

import SwiftUI

struct SortbyView: View {
    
    @State private var sortbyOrderNo: [String] = [
        "Hight to Lowest",
        "Lowest to Hight"
    ]
    @State private var sortbyOrderStatus: [String] = [
        "A to Z",
        "Z to A"
    ]
    @State private var sortbyCreationDate: [String] = [
        "Oldest to Newest",
        "Newest to Oldest"
    ]
    @State private var sortbyBookingDate: [String] = [
        "Oldest to Newest",
        "Newest to Oldest"
    ]
    @State private var sortbyCustomerName: [String] = [
        "A to Z",
        "Z to A"
    ]
    @State private var sortbyAmount: [String] = [
        "Hight to Lowest",
        "Lowest to Hight"
    ]
    
    var body: some View {
        GeometryReader { proxy in
            VStack {
                    Spacer().frame(height: 27)
                    Text("Sort By")
                        .font(MeiFontMontserrat.semiBold(size: 16.0))
                        .foregroundColor(MeiColor.black)
                    Spacer().frame(height: 15)
                    Divider()
                    Spacer().frame(height: 26)
//                    sort(by: "Order Number", array: sortbyOrderNo)
//                    sort(by: "Order Status", array: sortbyOrderStatus)
//                    sort(by: "Creation Date", array: sortbyCreationDate)
//                    sort(by: "Booking Date", array: sortbyBookingDate)
//                    sort(by: "Customer Name", array: sortbyCustomerName)
//                    sort(by: "Amount", array: sortbyAmount)
                sortoptions()
                  Spacer()
                
            }
        }
    }
    
    func sortoptions() -> some View {
        return VStack {
            VStack(spacing:10) {
                    HStack {
                        Text("Order Number")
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
                        Text("Order Status")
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
                        Text("Creation Date")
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
                        Text("Booking Date")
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
                        Text("Customer Name")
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
                        Text("Amount")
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
