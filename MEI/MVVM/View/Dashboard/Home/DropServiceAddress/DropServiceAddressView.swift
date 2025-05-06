//
//  DropServiceAddressView.swift
//  MEI
//
//  Created by Visions  IOS on 30/07/24.
//

import SwiftUI
//import GooglePlaces

struct DropServiceAddressView: View {
    @StateObject private var viewModel = BookingViewModel()
    @Environment(\.dismiss) var dismiss
//    @EnvironmentObject var sharedData : AppData
    @State private var apartmentZoneNumber: String = ""
    @State private var additionalDirections: String = ""
    @State private var city: String = ""
    @State private var isActiveCongratulationsView: Bool = false
    @State private var isActiveHereAddressAutoCompleteView: Bool = false
//    @State private var selectedPlace: GMSPlace? = nil
    @State private var showingPlacePicker = false
    @State var address: String = ""
    @State var latitude: Double = 0.0
    @State var longitude: Double = 0.0
    @State var supplierInfo: UserInfoModel
    @State var chooseService: ChooseServiceModel
    @State var autocompleteAddress: HereLookup?
    @State private var isLoaded: Bool = false
    @State private var orderNumber: String = ""
    @State private var bookingID: String = ""
    

    var body: some View {
        ZStack {
            VStack {
//                NavigationLink(destination: CongratulationsView(orderNumber: $orderNumber, orderId: $bookingID), isActive: $isActiveCongratulationsView) {
//                    EmptyView()
//                }
//                NavigationLink(destination: HereAddressAutoCompleteView(hereAddressLookup: $autocompleteAddress, comingFrom: .DropServiceAddressView), isActive: $isActiveHereAddressAutoCompleteView) {
//                    EmptyView()
//                }
////                NavigationLink(destination: LoginView(), isActive: $isActiveHereAddressAutoCompleteView) {
////                    EmptyView()
////                }
//                dropServiceAddressHeader
//                ScrollView {
//                    chooseYourAddress
//                    dropServiceAddressTextFields
//                }
//                bookForBottomButton
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActiveCongratulationsView) {
                            CongratulationsView(orderNumber: $orderNumber, orderId: $bookingID)
                        }
                        .navigationDestination(isPresented: $isActiveHereAddressAutoCompleteView) {
                            HereAddressAutoCompleteView(hereAddressLookup: $autocompleteAddress, comingFrom: .DropServiceAddressView)
                        }
                } else {
                    NavigationLink(destination: CongratulationsView(orderNumber: $orderNumber, orderId: $bookingID), isActive: $isActiveCongratulationsView) {
                        EmptyView()
                    }
                    NavigationLink(destination: HereAddressAutoCompleteView(hereAddressLookup: $autocompleteAddress, comingFrom: .DropServiceAddressView), isActive: $isActiveHereAddressAutoCompleteView) {
                        EmptyView()
                    }
                    mainView
                }
            }
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .navigationBarHidden(true)
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        .onAppear{
//            if isLoaded == false {
//                sharedData.dropHereSelectedPlace = nil
//                isLoaded = true
//            }
//            if let completeAddress = sharedData.dropHereSelectedPlace {
//            autocompleteAddress = completeAddress
            if let completeAddress = autocompleteAddress {
                city = completeAddress.address.city
                autocompleteAddress = completeAddress
                viewModel.autocompleteAddress = completeAddress
            }
            self.enableLightStatusBar(viewName: .DropServiceAddressView)
        }
    }
    
    private var mainView: some View {
        VStack {
            dropServiceAddressHeader
            ScrollView {
                chooseYourAddress
                dropServiceAddressTextFields
            }
            bookForBottomButton
        }
    }
    
    var dropServiceAddressHeader: some View {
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
            .padding(EdgeInsets(top: 20, leading: 13, bottom: 20, trailing: 20))
//            .padding(20)
        }
    }
    
    var chooseYourAddress: some View {
        VStack {
            HStack {                
                Text(autocompleteAddress?.title ?? LocalizedText.choose_your_address.localized())
                    .font(MeiFontMontserrat.bold(size: 14))
                    .foregroundColor(MeiColor.black)
                Spacer()
                Button(action: { 
//                    showingPlacePicker.toggle()
                    isActiveHereAddressAutoCompleteView = true
                }) {
                    Image(.iconLocation)
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
                        .tint(MeiColor.red)
                        .frame(width: 14,height: 17)
                }
                .frame(width: 40,height: 40)
                .background(MeiColor.white)
                .clipShape(Circle())
            }
            .padding(EdgeInsets(top: 6, leading: 15, bottom: 6, trailing: 15))
            .frame(height: 52)
            .background(MeiColor.lightPink)
            .cornerRadius(7)
        }
        .padding(EdgeInsets(top: 10, leading: 20, bottom: 10, trailing: 20))
//        .sheet(isPresented: $showingPlacePicker) {
//            PlacePickerView(selectedPlace: $selectedPlace)
//        }
//        .onChange(of: selectedPlace) { newValue in
//            if let place = newValue {
//                address = place.formattedAddress ?? ""
//                latitude = place.coordinate.latitude
//                longitude = place.coordinate.longitude
//                city = place.name ?? ""
//            }
//        }
    }
    
    var dropServiceAddressTextFields: some View {
        VStack(spacing: 30) {
            textFieldApartmentZoneNumber
            textFieldAdditionalDirections
            textFieldCity
            Spacer()
        }
        .padding(.all, 20)
    }
    
    private var textFieldApartmentZoneNumber: some View {
        VStack(spacing: 4) {
            HStack {
                HStack(spacing: 0) {
                    Image(.iconApartmentzone)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 15, height: 16.67)
                    Spacer()
                }
                .frame(width: 24, height: 22)
                Text(LocalizedText.apartmentzone_Number.uppercased())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                Spacer()
            }
            TextField(LocalizedText.enter_apartment_zone.localized(), text: $apartmentZoneNumber, onEditingChanged: { (editingChanged) in
                debugPrint("ApartmentZoneNumber text editingChanged")
            })
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1) // Border color and width
            )
        }
        .id(Field.organizationField)
    }
    
    private var textFieldAdditionalDirections: some View {
        VStack(spacing: 4) {
            HStack {
                HStack(spacing: 0) {
                    Image(.iconInfo)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16, height: 16)
                    Spacer()
                }
                .frame(width: 24, height: 22)
                Text(LocalizedText.additional_directions.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                Spacer()
            }
            TextField(LocalizedText.enter_directions.localized(), text: $additionalDirections, onEditingChanged: { (editingChanged) in
                debugPrint("AdditionalDirections text editingChanged")
            })
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1) // Border color and width
            )
        }
        .id(Field.organizationField)
    }
    
    private var textFieldCity: some View {
        VStack(spacing: 4) {
            HStack {
                HStack(spacing: 0) {
                    Image(.iconCity)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 16, height: 16)
                    Spacer()
                }
                .frame(width: 24, height: 22)
                Text(LocalizedText.city.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 15.0))
                Spacer()
            }
            TextField(LocalizedText.enter_city.localized(), text: $city, onEditingChanged: { (editingChanged) in
                debugPrint("City text editingChanged")
            })
            .allowsHitTesting(false)
            .font(MeiFontMontserrat.medium(size: 13.0))
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1) // Border color and width
            )
        }
        .id(Field.cityField)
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
//        if selectedPlace == nil {
        if autocompleteAddress == nil {
            viewModel.errorMessage = LocalizedText.choose_your_address.localized()
            viewModel.showAlert = true
//        } else if apartmentZoneNumber.isEmpty {
//            viewModel.errorMessage = LocalizedAlertText.please_enter_your_apartmentzone_name.localized()
//            viewModel.showAlert = true
//        } else if additionalDirections.isEmpty {
//            viewModel.errorMessage = LocalizedAlertText.please_enter_your_additional_direction.localized()
//            viewModel.showAlert = true
//        } else if city.isEmpty {
//            viewModel.errorMessage = LocalizedAlertText.please_enter_your_city_name.localized()
//            viewModel.showAlert = true
        } else {
            chooseService.apartmentZone = apartmentZoneNumber
            chooseService.bookingAddressAdditionalDirection = additionalDirections
            chooseService.city = city
            chooseService.bookingAddress = autocompleteAddress?.title ?? ""
            chooseService.isDelivery = true
            viewModel.callCreateBookingsApi(chooseService: chooseService) { status in
                self.bookingID = "\(viewModel.bookingData.booking_id)"
                self.orderNumber = viewModel.bookingData.order_number
                self.isActiveCongratulationsView = status
            }
        }
        
    }
}

//#Preview {
//    DropServiceAddressView()
//}
