//
//  PickServiceAddressView.swift
//  MEI
//
//  Created by Visions  IOS on 30/07/24.
//

import SwiftUI

struct PickServiceAddressView: View {
    
    @StateObject private var viewModel = BookingViewModel()
    @Environment(\.dismiss) var dismiss
    @State private var isActiveCongratulationsView: Bool = false
    @State var supplierInfo: UserInfoModel
    @State var chooseService: ChooseServiceModel
    @State private var orderNumber: String = ""
    @State private var bookingID: String = ""
    
    
    var body: some View {
        ZStack {
            VStack {
//                NavigationLink(destination: CongratulationsView(orderNumber: $orderNumber, orderId: $bookingID), isActive: $isActiveCongratulationsView) {
//                    EmptyView()
//                }
//                pickSerivceAddressHeader
//                ScrollView {
//                    Spacer().frame(height: 10)
//                    VStack(alignment: .leading,spacing: 20) {
//                        Text(LocalizedText.collect_services_and_products_at_the_following_address.localized())
//                            .font(MeiFontMontserrat.medium(size: 15))
//                            .foregroundColor(MeiColor.gray)
//                        pickSerivceAddress
//                        VStack(alignment: .leading,spacing: 4) {
//                            Text(LocalizedText.additional_directions.localized())
//                                .font(MeiFontMontserrat.bold(size: 15))
//                                .foregroundColor(MeiColor.black)
//                            Text(supplierInfo.additional_direction ?? "")
//                                .font(MeiFontMontserrat.medium(size: 13))
//                                .foregroundColor(MeiColor.gray)
//                        }
//                    }
//                    .padding(.horizontal, 20)
//                }
//                bookForBottomButton
                
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActiveCongratulationsView) {
                            CongratulationsView(orderNumber: $orderNumber, orderId: $bookingID)
                        }
                } else {
                    NavigationLink(destination: CongratulationsView(orderNumber: $orderNumber, orderId: $bookingID), isActive: $isActiveCongratulationsView) {
                        EmptyView()
                    }
                    mainView
                }
                
            }
            .navigationBarHidden(true)
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    private var mainView: some View {
        VStack {
            pickSerivceAddressHeader
            ScrollView {
                Spacer().frame(height: 10)
                VStack(alignment: .leading,spacing: 20) {
                    Text(LocalizedText.collect_services_and_products_at_the_following_address.localized())
                        .font(MeiFontMontserrat.medium(size: 15))
                        .foregroundColor(MeiColor.gray)
                    pickSerivceAddress
                    VStack(alignment: .leading,spacing: 4) {
                        Text(LocalizedText.additional_directions.localized())
                            .font(MeiFontMontserrat.bold(size: 15))
                            .foregroundColor(MeiColor.black)
                        Text(supplierInfo.additional_direction ?? "")
                            .font(MeiFontMontserrat.medium(size: 13))
                            .foregroundColor(MeiColor.gray)
                    }
                }
                .padding(.horizontal, 20)
            }
            bookForBottomButton
        }
    }
    
    var pickSerivceAddressHeader: some View {
        VStack {
            HStack(spacing: 20) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .renderingMode(.template)
                        .tint(MeiColor.black)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 8, height: 13)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.address.localized())
                    .font(MeiFontMontserrat.bold(size: 16))
                    .foregroundColor(MeiColor.black)
                    .lineLimit(1)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .frame(height: 21)
//            .padding(20)
            .padding(EdgeInsets(top: 20, leading: 13, bottom: 20, trailing: 20))
        }
    }
    
    var pickSerivceAddress: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(.iconLocation)
                    .renderingMode(.template)
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(MeiColor.red)
                    .frame(width: 14, height: 17)
                Text(LocalizedText.address.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 14))
                    .foregroundColor(MeiColor.black)
                Spacer()
            }
            Text(supplierInfo.address ?? "")
                .font(MeiFontMontserrat.medium(size: 13))
                .foregroundColor(MeiColor.gray)
        }
        .padding(.all, 20)
        .background(MeiColor.lightPink)
        .cornerRadius(7)
    }
    
    var bookForBottomButton: some View {
        Button {
            actionBooKForButton()
        } label: {
            Text("\(LocalizedText.book_for.localized().uppercased()) \(supplierInfo.currency_symbol ?? "")\(chooseService.totalPrice, specifier: "%.2f")")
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
    
    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("action back button")
        self.dismiss()
    }
    
    func actionBooKForButton() {
        //navigate to
        print("action book for")
        chooseService.bookingAddress = supplierInfo.address
        chooseService.bookingAddressAdditionalDirection = supplierInfo.additional_direction
        chooseService.state = supplierInfo.state
        chooseService.district = supplierInfo.district
        chooseService.address_country = supplierInfo.address_country
        viewModel.bookingAddress = BookingAddress(city: supplierInfo.booking_address_response?.city ?? "", countryCode: supplierInfo.booking_address_response?.countryCode, countryName: supplierInfo.booking_address_response?.countryName, county: supplierInfo.booking_address_response?.county, district: supplierInfo.booking_address_response?.district, label: supplierInfo.booking_address_response?.label, postalCode: supplierInfo.booking_address_response?.postalCode, state: supplierInfo.booking_address_response?.state, stateCode: supplierInfo.booking_address_response?.stateCode)
        viewModel.callCreateBookingsApi(chooseService: chooseService) { status in
            self.bookingID = "\(viewModel.bookingData.booking_id)"
            self.orderNumber = viewModel.bookingData.order_number
            self.isActiveCongratulationsView = status
        }
    }
}

//#Preview {
//    PickServiceAddressView()
//}
