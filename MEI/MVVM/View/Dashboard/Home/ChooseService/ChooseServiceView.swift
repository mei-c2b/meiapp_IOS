//
//  ChooseServiceView.swift
//  MEI
//
//  Created by Visions  IOS on 29/07/24.
//

import SwiftUI

//struct ChooseServiceViewTest: View {
//    @Environment(\.dismiss) var dismiss
//    @State var supplierID: Int
//    @State var supplierInfo: UserInfoModel
//    
//    @StateObject private var viewModel = ChooseServiceViewModel()
//    @State private var showingAlert: Bool = false
//    @State private var showingAlertAdditionalInformationPopUpView: Bool = false
//    @State private var moreDataStringArray: [String] = []
//    @State private var showingCategorySubcategoryDetail: Bool = false
//    @State private var agreeWithAdditionalFee: Bool = false
//    @State private var isActiveDropServiceAddressView: Bool = false
//    @State private var isActivePickServiceAddressView: Bool = false
//
//    var body: some View {
//        ZStack {
//            VStack{
//                Button(action: { actionBack() }) {
//                    Text("back to view")
//                }
//            }
//        }
//    }
//    
//    func actionBack() {
//        dismiss()
//    }
//}

struct ChooseServiceView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = ChooseServiceViewModel()
    @State private var showingAlert: Bool = false
    @State private var showingAlertAdditionalInformationPopUpView: Bool = false
    @State private var moreDataStringArray: [String] = []
    @State private var showingCategorySubcategoryDetail: Bool = false
    @State private var agreeWithAdditionalFee: Bool = false
    @State private var isActiveDropServiceAddressView: Bool = false
    @State private var isActivePickServiceAddressView: Bool = false
    @State var supplierID: Int
    @State var supplierInfo: UserInfoModel


//    // State variable to hold the selected item
//    @State private var selectedItem: String = ""
//    @FocusState var isQuantityFocused:Bool
    
    //hours
    let hours = Array(0...24).map { String($0) }
    @State private var selectedHours: String = "00"
    @State private var showHours = false
    @State private var hourIndex: Int? = 0
    @State private var listHourIndex: Int?
    //mintues
    let mintues = ["00","30"]
    @State private var selectedMintues: String = "00"
    @State private var showMintues = false
    @State private var mintuesIndex: Int? = 0
    @State private var listMintuesIndex: Int?
    @State private var selectedColor: Color = MeiColor.lightGray
    @State private var isDateTimePickerView: Bool = false
    
    @State private var isLoaded: Bool = false
    
//
    var body: some View {
        NavigationLink(destination: DropServiceAddressView(supplierInfo:supplierInfo, chooseService: viewModel.chooseService), isActive: $isActiveDropServiceAddressView) {
            EmptyView()
        }
        NavigationLink(destination: PickServiceAddressView(supplierInfo:supplierInfo, chooseService: viewModel.chooseService), isActive: $isActivePickServiceAddressView) {
            EmptyView()
        }
        ZStack {
            VStack {
                chooseServiceHeader
                chooseServiceList
                chooseServiceAddress
                chooseServiceInfo
                chooseServiceProceedBottomButton

            }
            .onAppear{
                viewModel.chooseService.supplierID = self.supplierID
            }
            .task {
                if isLoaded == false {
                    isLoaded = true
                    viewModel.callSupplierServicesApi(supplierID: supplierID) { status in }
                }
            }
            .overlay(content: {

                if showHours {
                    ZStack { DropDownMenu(options: hours, selectedOptionIndex: $hourIndex, showDropdown: $showHours) }.frame(maxWidth: .infinity, maxHeight: .infinity).background(.black.opacity(0.5)).onTapGesture {
                        showHours = false
                    }
                }
                if showMintues {
                    ZStack { DropDownMenu(options: mintues, selectedOptionIndex: $mintuesIndex, showDropdown: $showMintues) }.frame(maxWidth: .infinity, maxHeight: .infinity).background(.black.opacity(0.5)).onTapGesture {
                        showMintues = false
                    }
                }
//
                if showingAlert == true {
                    AdditionalDeliveryFeePopUpView(actionYes: {
                        self.agreeWithAdditionalFee = true
                        self.viewModel.isDeliveryAtYourAddress = true
                        self.showingAlert = false
                        hideKeyboard()
                    }, actionNo: {
                        self.agreeWithAdditionalFee = false
                        self.viewModel.isDeliveryAtYourAddress = false
                        self.showingAlert = false
                        hideKeyboard()
                    })
                    .onTapGesture{
                        hideKeyboard()
                    }
                } else if showingCategorySubcategoryDetail == true {
                    CategorySubCategoryPopView(data: moreDataStringArray) {
                        self.showingCategorySubcategoryDetail = false
                    }
                } else if showingAlertAdditionalInformationPopUpView {
                    AdditionalInformationPopUpView { text in
                        self.showingAlertAdditionalInformationPopUpView = false
                        self.viewModel.chooseService.bookingAdditionalInformation = text
                        if agreeWithAdditionalFee == true {
                            self.isActiveDropServiceAddressView = true
                            hideKeyboard()
                        } else {
//                            if viewModel.validate() {
                                self.isActivePickServiceAddressView = true
//                            }
                            hideKeyboard()
                        }
                    } actionClose: {
                        showingAlertAdditionalInformationPopUpView = false
                        hideKeyboard()
                    }
                    .onTapGesture{
                        hideKeyboard()
                    }
                } else if isDateTimePickerView {
                    DateTimePickerView(date: viewModel.selectedServiceDate) {
                        print("DateTimePicker: is dismiss")
                        isDateTimePickerView = false
                    } onOk: { date in
                        print("DateTimePicker: is dismiss with date")
                        viewModel.selectedServiceDate = date
                        viewModel.chooseService.bookingDateTime = dateToString(date, formate: DateFormate.bookingDateRequest)
                        isDateTimePickerView = false
                    }

                }
            })
            .navigationBarHidden(true)
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }

            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    var chooseServiceHeader: some View {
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
            .frame(height: 20)
            Text(LocalizedText.select_what_you_need.localized())
                .font(MeiFontMontserrat.bold(size: 16))
                .foregroundColor(MeiColor.black)
                .padding(.trailing, 20)
                .frame(maxWidth: .infinity, alignment: .center)
                .lineLimit(1)
                .frame(height: 20)
        }
        .frame(height: 21)
        .padding(20)
    }
    
    var chooseServiceList: some View {
        VStack {
            Text(LocalizedText.please_choose_the_services_and_or_products_you_want.localized())
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(MeiFontMontserrat.medium(size: 15))
                .foregroundColor(MeiColor.gray)
                .padding(.horizontal,20)
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible())], spacing: 20) {
                    ForEach(Array(viewModel.services.enumerated()), id: \.offset) { index, service in
                        self.service(index, service)
                            .onAppear {
                                if viewModel.services.count-1 == index {
                                    viewModel.loadMoreSupplierServicesApi(supplierID: supplierID) { status in }
                                }
                            }
                    }
                }
                .padding(EdgeInsets(top: 10, leading: 20, bottom: 20, trailing: 20))
            }
            .refreshable {
                viewModel.callSupplierServicesApi(supplierID: supplierID) { status in }
            }
        }
        .onChange(of: showMintues) { newValue in
            if newValue == false {
                selectedMintues = "00"
                if let sIndex: Int = listMintuesIndex {
                    if let mIndex: Int = mintuesIndex {
                        viewModel.services[sIndex].mintues = Int(mintues[mIndex]) ?? 0
                    }
                }
                listMintuesIndex = nil
                mintuesIndex =  nil
            }
        }
        .onChange(of: showHours) { newValue in
            if newValue == false {
                selectedHours = "00"
                if let sIndex: Int = listHourIndex {
                    if let hIndex: Int = hourIndex {
                        viewModel.services[sIndex].hours = Int(hours[hIndex]) ?? 0
                    }
                }
                listHourIndex = nil
                hourIndex =  nil
            }
        }
    }
                        
    
    func service(_ index: Int, _ service: PortfolioItem) -> some View {
        return VStack {
            Button(action: {
                debugPrint("choose service: item on tappped")
                viewModel.services[index].isSelected.toggle()
            }, label: {
                VStack(spacing: 0, content: {
                    HStack(spacing: 14.0, content: {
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
                        .clipShape(Circle())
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
                            let tempPrice = String(format: "%.2f", (Double(service.item_price ?? 0.0)))
                            Text((service.currency_symbol ?? "")+tempPrice+" / "+((service.item_unit ?? "") == UnityMeasure.hourly.text ? LocalizedText.hourly.localized() : LocalizedText.qty_colon.localized() + " \(service.item_quantity ?? 0) \(service.measurement_title ?? "")"))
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
                                                actionMoreButton(index, service)
                                            }
                                    }
                                }
                            }
                            if service.item_unit == UnityMeasure.hourly.text {
                                HStack(spacing: 15) {
                                    HStack(spacing:4) {
                                        let hours: String = "\(service.hours < 10 ? "0" : "")\(service.hours)"
                                        Text(LocalizedText.hrs_colon.localized())
                                            .font(MeiFontMontserrat.semiBold(size: 12.0))
                                            .foregroundColor(MeiColor.black)
                                            .lineLimit(1)
                                        Button(action: {
                                            selectedHours = hours;
    //                                        hourIndex = self.hours.indices{ self.hours[$0] == hours }
                                            for i in 0..<self.hours.count {
                                                if self.hours[i] == "\(service.hours)" {
                                                    hourIndex = i
                                                    break;
                                                }
                                            }
                                            listHourIndex = index;
                                            showHours = true
                                        }) {
                                            HStack(spacing: 8) {
                                                Text(hours)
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
    //                            DropDownMenu(options: hours, selectedOptionIndex: service.selectedItemIndex, showDropdown: service.showItemDropDown)
                                    }
                                    
                                    HStack(spacing:4) {
                                        let mintues: String = "\(service.mintues < 10 ? "0" : "")\(service.mintues)"
                                        Text(LocalizedText.mins_colon.localized())
                                            .font(MeiFontMontserrat.semiBold(size: 12.0))
                                            .foregroundColor(MeiColor.black)
                                            .lineLimit(1)
                                        Button(action: {
                                            selectedMintues = mintues;
    //                                        mintuesIndex = self.mintues.indices{ self.mintues[$0] == mintues }
                                            for i in 0..<self.mintues.count {
                                                if self.mintues[i] == mintues {
                                                    mintuesIndex = i
                                                    break;
                                                }
                                            }
                                            listMintuesIndex = index;
                                            showMintues = true
                                        }) {
                                            HStack(spacing: 8) {
                                                Text(mintues)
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
                                    Button(action: { viewModel.decrimentQuantity(index) }) {
                                        Image(.iconMinus)
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 20,height: 20)
                                    }
                                    HStack {
                                        Text("\(service.selectedQuantity)")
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
                                    Button(action: { viewModel.incrementQuantity(index) }) {
                                        Image(.iconPlus)
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 20,height: 20)
                                    }
                                }
                            }
//
                        })
                    })
    //                .background(.green)
                })
                .padding(EdgeInsets(top: 15, leading: 15, bottom: 15, trailing: 15))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .frame(height: 133)
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(service.isSelected ? MeiColor.red : MeiColor.lightGray, lineWidth: 1)
                    )
            })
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
                        hideKeyboard()
                        if self.agreeWithAdditionalFee == false {
                            self.showingAlert = true
                        } else {
                            self.agreeWithAdditionalFee = false
                            self.viewModel.isDeliveryAtYourAddress = false
                        }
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
                    Text(viewModel.selectedServiceDate != nil ? dateToString(viewModel.selectedServiceDate!, formate: DateFormate.bookingDateRequest) : LocalizedText.select_date_slash_Time.localized())
                        .font(MeiFontMontserrat.semiBold(size: 13.0))
                        .foregroundColor(viewModel.selectedServiceDate != nil ? MeiColor.black : Color(uiColor: .placeholderText))
                        .lineLimit(1)
                        .padding(.horizontal,2)
                        .padding(.vertical,10)
                        .onTapGesture {
                            isDateTimePickerView.toggle()
                        }
//                        .overlay {
//                            ZStack {
//                                VStack {
//                                    DatePicker("Select a Date",
//                                               selection: $selectedDate,
//                                               in: Date()...,
//                                               displayedComponents: [.date,.hourAndMinute]
//                                               
//                                    )
//                                    .datePickerStyle(.compact)
//                                    .environment(\.locale, .init(identifier: "en_GB"))
//                                    .padding(.trailing,18)
//                                    .onChange(of: selectedDate) { newValue in
//                                        viewModel.selectedServiceDate = newValue
//                                        viewModel.chooseService.bookingDateTime = dateToString(newValue, formate: DateFormate.dd_MMM_yy_HHColonmm)
//                                    }
//                                }
//                                Text(viewModel.selectedServiceDate != nil ? dateToString(viewModel.selectedServiceDate!, formate: DateFormate.bookingDateRequest) : LocalizedText.select_a_date.localized())
//                                    .font(MeiFontMontserrat.semiBold(size: 13.0))
//                                    .foregroundColor(MeiColor.black)
//                                    .lineLimit(1)
//                                    .padding(.horizontal,2)
//                                    .padding(.vertical,10)
//                                    .background(MeiColor.pink)
//                                    .allowsHitTesting(false)
//                            }
//                        }
//                        .clipped()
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
            .disabled(viewModel.services.isEmpty)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
            .padding(20.0)
            .contentShape(Rectangle())
        
    }
    
    func actionMoreButton(_ index: Int,_ supplierService: PortfolioItem) {
        let data: [String] = (supplierService.categories ?? []).map({ "\($0.category_name ?? "") | \($0.sub_category_name ?? "")" })
        if data.count > 1 {
            self.moreDataStringArray = data
            self.showingCategorySubcategoryDetail = true
        }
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
        viewModel.minimumPrice = supplierInfo.min_price ?? 0.0
        viewModel.chooseService.paymentMode = PaymentMode.offline.text
        if viewModel.validate() {
            self.showingAlertAdditionalInformationPopUpView = true
        }
    }
}

#Preview {
    ChooseServiceView(supplierID: 1, supplierInfo: UserInfoModel())
}

