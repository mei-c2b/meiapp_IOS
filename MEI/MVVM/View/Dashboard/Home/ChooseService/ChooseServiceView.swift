//
//  ChooseServiceView.swift
//  MEI
//
//  Created by Visions  IOS on 29/07/24.
//

import SwiftUI

struct ChooseServiceView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = ChooseServiceViewModel()
    @State private var showingAlert: Bool = false
    @State private var showingAlertAdditionalInformationPopUpView: Bool = false
    @State private var showingCategorySubcategoryDetail: Bool = false
    @State private var agreeWithAdditionalFee: Bool = false
    @State private var isActiveDropServiceAddressView: Bool = false
    @State private var isActivePickServiceAddressView: Bool = false
    @State var supplierID: Int
    @State private var selectedDate: Date = Date()
    @State private var selectedServiceDate: Date?
    
    // Sample data for the dropdown
    let hours: [Int] = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24]
    let mintues: [Int] = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24]
    
    // State variable to hold the selected item
    @State private var selectedItem: String = ""
    
    var body: some View {
        VStack {
            NavigationLink(destination: DropServiceAddressView(), isActive: $isActiveDropServiceAddressView) {
                EmptyView()
            }
            NavigationLink(destination: PickServiceAddressView(), isActive: $isActivePickServiceAddressView) {
                EmptyView()
            }
            chooseServiceHeader
            chooseServiceList
            chooseServiceAddress
            chooseServiceInfo
            chooseServiceProceedBottomButton
        }
        .task {
            viewModel.callSupplierServicesApi(supplierID: supplierID) { status in }
        }
        .overlay(content: {
            if showingAlert == true {
                AdditionalDeliveryFeePopUpView(actionYes: {
                    self.agreeWithAdditionalFee = true
                    self.showingAlert = false
                }, actionNo: {
                    self.agreeWithAdditionalFee = false
                    self.showingAlert = false
                })
            } else if showingCategorySubcategoryDetail == true {
//                CategorySubCategoryPopView {
//                    self.showingCategorySubcategoryDetail = false
//                }
            } else if showingAlertAdditionalInformationPopUpView {
                AdditionalInformationPopUpView { text in
                    self.showingAlertAdditionalInformationPopUpView = false
                    if agreeWithAdditionalFee == true {
                        self.isActiveDropServiceAddressView = true
                    } else {
                        self.isActivePickServiceAddressView = true
                    }
                }
            }
        })
        .navigationBarHidden(true)
    }
    
    var chooseServiceHeader: some View {
        VStack {
//            GeometryReader { geometry in
                HStack(spacing: 0) {
                    Button {
                        actionBackButton()
                    } label: {
                        Image(.iconBack)
                            .renderingMode(.template)
                            .tint(MeiColor.black)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 6, height: 11)
                    }
                    .frame(width: 20)
                    Spacer()
                    Text(LocalizedText.select_what_you_need.localized())
                        .font(MeiFontMontserrat.bold(size: 16))
                        .foregroundColor(MeiColor.black)
                        .padding(.horizontal, 20)
                        .lineLimit(1)
                    Spacer()
                                   Spacer()
                                        .frame(width: 20)
                    
                }
                .frame(height: 21)
                .padding(20)
//            }
        }
    }
    
    var chooseServiceList: some View {
            ScrollView {
                VStack {
                    Text(LocalizedText.please_choose_the_services_and_or_products_you_want.localized())
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(MeiFontMontserrat.medium(size: 15))
                        .foregroundColor(MeiColor.gray)
                        .padding(.horizontal,20)
                    LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                        ForEach(Array(viewModel.services.enumerated()), id: \.offset) { index, service in
                            self.service(index, service)
                        }
                    }
                    .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 20))
                }
            }
    }
    
    func service(_ index: Int, _ service: PortfolioItem) -> some View {
        return VStack {
            VStack(spacing: 0, content: {
                HStack(spacing: 14.0, content: {
//                    VStack {
//                        Image(.iconAirplane)
//                            .aspectRatio(contentMode: .fit)
//                            .frame(width: 80,height: 80)
//                            .clipShape(Circle())
//                    }
                    AsyncImage(url: URL(string: ServerURL.imageUrl+(service.categories?.first?.category_icon ?? ""))) { phase in
                        switch phase {
                        case .failure:
                            Image("placeholder_image")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        default:
                            ProgressView()
                        }
                    }
                    .frame(width: 102, height: 102)
                    .overlay {
                        Circle()
                            .stroke(MeiColor.red, lineWidth: 1.3)
                    }
                    VStack(alignment: .leading,spacing: nil, content: {
                        Text(service.item_name ?? "")
                               .font(MeiFontMontserrat.semiBold(size: 15.0))
                               .foregroundColor(MeiColor.black)
                               .lineLimit(1)
                        Spacer().frame(height: 1.0)
                        Text("$"+"\(Double(service.item_price ?? 0.0))"+" / "+((service.item_unit ?? "") == "0" ? LocalizedText.hourly.localized() : LocalizedText.qty_colon.localized() + " \(service.item_quantity ?? 0)"))
                               .font(MeiFontMontserrat.semiBold(size: 13.0))
                               .foregroundColor(MeiColor.red)
                               .lineLimit(1)
                        Spacer().frame(height: 7.0)
                        if let firstItem: PortfolioItemCategories = service.categories?.first {
                            HStack {
                                Text("\(firstItem.category_name ?? "") | \(firstItem.sub_category_name ?? "")")
                                    .font(MeiFontMontserrat.medium(size: 12.0))
                                    .foregroundColor(MeiColor.gray)
                                    .lineLimit(1)
                                Spacer()
                                if (service.categories?.count ?? 0) > 1 {
                                    Text(LocalizedText.more___.localized())
                                        .font(MeiFontMontserrat.medium(size: 13.0))
                                        .foregroundColor(MeiColor.red)
                                        .onTapGesture {
                                            self.showingCategorySubcategoryDetail = true
                                        }
                                }
                            }
                        }
                        if service.item_unit == "0" {
                            HStack(spacing: 15) {
                                HStack(spacing:4) {
                                    Text(LocalizedText.hrs_colon.localized())
                                        .font(MeiFontMontserrat.semiBold(size: 12.0))
                                        .foregroundColor(MeiColor.black)
                                        .lineLimit(1)
                                    Button(action: { }) {
                                        HStack(spacing: 8) {
                                            Text("\(02)")
                                                .font(MeiFontMontserrat.medium(size: 13.0))
                                                .foregroundColor(MeiColor.gray)
                                                .lineLimit(1)
                                            Image(.iconDown)
                                                .renderingMode(.template)
                                                .tint(MeiColor.gray)
                                                .aspectRatio(contentMode: .fit)
                                                .frame(width: 9,height: 4)
                                        }
                                        .padding(.horizontal, 4)
                                    }
                                    .frame(width: 44, height: 20)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 2)
                                            .stroke(MeiColor.lightGray, lineWidth: 1)
                                        )
                                }
                                
                                HStack(spacing:4) {
                                    Text(LocalizedText.mins_colon.localized())
                                        .font(MeiFontMontserrat.semiBold(size: 12.0))
                                        .foregroundColor(MeiColor.black)
                                        .lineLimit(1)
                                    Button(action: { }) {
                                        HStack(spacing: 8) {
                                            Text("\(30)")
                                                .font(MeiFontMontserrat.medium(size: 13.0))
                                                .foregroundColor(MeiColor.gray)
                                                .lineLimit(1)
                                            Image(.iconDown)
                                                .renderingMode(.template)
                                                .tint(MeiColor.gray)
                                                .aspectRatio(contentMode: .fit)
                                                .frame(width: 9,height: 4)
                                        }
                                        .padding(.horizontal, 4)
                                    }
                                    .frame(width: 44, height: 20)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 2)
                                            .stroke(MeiColor.lightGray, lineWidth: 1)
                                        )
                                }
                            }
                        } else {
                            HStack(spacing: 6.0) {
                                Text(LocalizedText.qty_colon.localized())
                                    .font(MeiFontMontserrat.semiBold(size: 12.0))
                                    .foregroundColor(MeiColor.black)
                                    .lineLimit(1)
                                Button(action: {}) {
                                    Image(.iconMinus)
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 20,height: 20)
                                }
                                HStack {
                                    Text("\(1)")
                                        .font(MeiFontMontserrat.medium(size: 13.0))
                                        .foregroundColor(MeiColor.gray)
                                        .lineLimit(1)
                                        .padding(.horizontal,2)
                                }
                                .frame(width: 30, height: 20)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 2)
                                        .stroke(MeiColor.lightGray, lineWidth: 1)
                                    )
                                Button(action: {}) {
                                    Image(.iconPlus)
                                        .aspectRatio(contentMode: .fit)
                                        .frame(width: 20,height: 20)
                                }
                            }
                        }
                        
                    })
                })
            })
            .padding(EdgeInsets(top: 15, leading: 15, bottom: 15, trailing: 15))
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .frame(height: 133)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(MeiColor.lightGray, lineWidth: 1)
                )
        }
    }
    
    var chooseServiceAddress: some View {
        VStack {
            VStack(spacing:10) {
                HStack {
                    Text(LocalizedText.delivery_at_your_address.localized())
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(MeiColor.black)
                        .lineLimit(1)
                        .padding(.horizontal,2)
                    Spacer()
                    Button(action: {
//                        AdditionalDeliveryFeePopUpView
                        self.showingAlert = true
                    }) {
                        Image(agreeWithAdditionalFee ? .iconSelectedCheckbox : .iconUnselectedCheckbox)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 15,height: 15)
                    }
                }
                HStack {
                    Text(LocalizedText.date_time.localized())
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(MeiColor.black)
                        .lineLimit(1)
                        .padding(.horizontal,2)
                    Spacer()
                    Text(selectedServiceDate != nil ? dateToString(selectedServiceDate!, formate: DateFormate.dd_MMM_yy_Line_HH_mm) : LocalizedText.select_a_date.localized())
                        .font(MeiFontMontserrat.semiBold(size: 13.0))
                        .foregroundColor(selectedServiceDate != nil ? MeiColor.black : Color(uiColor: .placeholderText))
                        .lineLimit(1)
                        .padding(.horizontal,2)
                        .padding(.vertical,10)
                        .overlay {
                            ZStack {
                                DatePicker("Select a Date",
                                           selection: $selectedDate,
                                           in: Date()...,
                                           displayedComponents: [.date, .hourAndMinute]
                                           
                                )
                                .datePickerStyle(.compact)
                                .environment(\.locale, .init(identifier: "en_GB"))
                                .padding(.trailing,18)
                                .onChange(of: selectedDate) { newValue in
                                    selectedServiceDate = newValue
                                }
                                
                                Text(selectedServiceDate != nil ? dateToString(selectedServiceDate!, formate: DateFormate.dd_MMM_yy_Line_HH_mm) : LocalizedText.select_a_date.localized())
                                    .font(MeiFontMontserrat.semiBold(size: 13.0))
                                    .foregroundColor(MeiColor.black)
                                    .lineLimit(1)
                                    .padding(.horizontal,2)
                                    .padding(.vertical,10)
                                    .background(MeiColor.pink)
                                    .allowsHitTesting(false)
                            }
                        }
                        .clipped()
                }
            }
            .padding(.all, 20)
            .background(MeiColor.pink)
            .cornerRadius(20)
        }
        .padding(.horizontal, 20)
    }
    
    var chooseServiceInfo: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(.iconInfo2)
                .renderingMode(.template)
                .aspectRatio(contentMode: .fit)
                .frame(width: 20,height: 20)
                .tint(MeiColor.black)
            Text(LocalizedText.an_additional_delivery_fee_may_be_charged_later_by_the_supplier.localized())
                .font(MeiFontMontserrat.medium(size: 13.0))
                .foregroundColor(MeiColor.black)
                .padding(.horizontal,2)
        }
        .padding(EdgeInsets(top: 20, leading: 20, bottom: 0, trailing: 20))
    }
    
    var chooseServiceProceedBottomButton: some View {
            Button {
                actionProceedButton()
            } label: {
                Text(LocalizedText.proceed.localized().uppercased())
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
            .contentShape(Rectangle())
    }
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    //this function called when procced button on tapped
    func actionProceedButton() {
        //navigate to
        debugPrint("action procced button")
        self.showingAlertAdditionalInformationPopUpView = true
    }
}

#Preview {
    ChooseServiceView(supplierID: 1)
}
