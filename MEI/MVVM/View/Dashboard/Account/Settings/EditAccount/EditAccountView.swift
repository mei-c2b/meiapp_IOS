//
//  EditAccountView.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import SwiftUI
//import GooglePlaces
import AVFoundation

struct EditAccountView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = EditAccountViewModel()
    @State private var showingAlert = false
//    @State private var selectedPlace: GMSPlace? = nil
//    @State private var showingPlacePicker = false
    @StateObject private var keyboardObserver = KeyboardObserver()
    @State private var scrollViewProxy: ScrollViewProxy?
    @State private var isDismiss = false
    
    @State var genderOption = [
        LocalizedText.male.localized(),
        LocalizedText.female.localized(),
        LocalizedText.not_identified.localized()
       ]
    
    //photo picker property
    @State private var showPhotoPickerOption = false
    @State private var showPhotoLibrary = false
    @State private var showCamera = false
    
    //textfield focus property
    @FocusState var isFirstNameFocused:Bool
    @FocusState var isLastNameFocused:Bool
    @FocusState var isGenderFocused:Bool
    @FocusState var isCompanyNameFocused:Bool
    @FocusState var isAddressFocused:Bool
    @FocusState var isApartmentzoneFocused:Bool
    @FocusState var isAdditionalDirectionFocused:Bool
    @FocusState var isCityFocused:Bool
    
    @State private var autocompleteAddress: HereLookup?
    @State private var isActiveHereAddressAutoCompleteView:Bool = false
    
    @State private var isLoaded: Bool = false
    @StateObject private var cameraManager = CameraManager()
    
    
    //MARK: View
    var body: some View {
        ZStack{
//            NavigationLink(destination: HereAddressAutoCompleteView(hereAddressLookup: $autocompleteAddress, comingFrom: .SupplierAddInformationView), isActive: $isActiveHereAddressAutoCompleteView) {
//                EmptyView()
//            }
//            VStack {
//                editAccountHeader
//                editAccountTextFields
//                if keyboardObserver.isKeyboardVisible == false {
//                    editAccountNextBottomButton
//                }
//            }
            VStack {
                if #available(iOS 16.0, *) {
                    mainView
                        .navigationDestination(isPresented: $isActiveHereAddressAutoCompleteView) { HereAddressAutoCompleteView(hereAddressLookup: $autocompleteAddress, comingFrom: .SupplierAddInformationView)
                        }
                } else {
                    NavigationLink(destination: HereAddressAutoCompleteView(hereAddressLookup: $autocompleteAddress, comingFrom: .SupplierAddInformationView), isActive: $isActiveHereAddressAutoCompleteView) {
                        EmptyView()
                    }
                    mainView
                }
            }
            
            .navigationBarHidden(true)
            .task {
                if isLoaded == false {
                    isLoaded = true
                    viewModel.callProfileApi { status in
                        showingAlert = !status
                    }
                }
            }
            .alert(isPresented: $showingAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())){
                    if isDismiss {
                        actionBackButton()
                    } else if viewModel.alertMessage == LocalizedText.go_to_settings_and_allow_the_required_permissions.localized() {
                        cameraManager.openAppSettings()
                    }
                })
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
        .onAppear {
            self.enableLightStatusBar(viewName: .EditAccountView)
        }
    }
    
    
    private var mainView: some View {
        VStack {
            editAccountHeader
            editAccountTextFields
            if keyboardObserver.isKeyboardVisible == false {
                editAccountNextBottomButton
            }
        }
    }
    
    private var editAccountHeader: some View {
        VStack {
            HStack(spacing: 20) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
//                        .frame(width: 20,height: 20)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 8, height: 13)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.account.localized())
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .padding(.horizontal, 20)
                    .lineLimit(1)
                Spacer()
               Spacer()
                    .frame(width: 20)
                
            }
            .frame(height: 21)
            .padding(20)
        }
        .frame(height: 61)
    }
    
    private var editAccountTextFields: some View {
        ZStack {
            ScrollViewReader { scrollViewProxy in
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 29, content: {
                        HStack(content: {
                            HStack{
                                if (UIImage(named: "placeholder_profile")!) != viewModel.image {
                                    Image(uiImage: viewModel.image)
                                        .resizable()
                                        .scaledToFit()
                                        .aspectRatio(contentMode: .fill)
                                } else {
                                    AsyncImage(url: URL(string: ServerURL.imageUrl+Prefs.shared.isProfileImage)) { phase in
                                        switch phase {
                                        case .failure:
                                            Image(.placeholderProfile)
                                                .resizable()
                                                .aspectRatio(contentMode: .fit)
                                        case .success(let image):
                                            image
                                                .resizable()
                                                .scaledToFit()
                                                .aspectRatio(contentMode: .fill)
                                        default:
                                            ProgressView()
                                        }
                                    }
                                }
                            }
                            .frame(width: 103, height: 103)
                            .background(MeiColor.white)
                            .clipShape(Circle())
                            .overlay {
                                Circle()
                                    .stroke(MeiColor.red, lineWidth: 3.0)
                                    .overlay {
                                        VStack{
                                            Spacer()
                                            HStack{
                                                Spacer()
                                                Button {
                                                    actionEditAccountPhotoButton()
                                                } label: {
                                                    Image(.iconEdit)
                                                        .resizable()
                                                        .aspectRatio(contentMode: .fit)
                                                        .frame(width: 15,height: 15)
                                                }
                                                .frame(width: 36,height: 36)
                                                .background(MeiColor.red)
                                                .clipShape(Circle())
                                            }
                                        }
                                    }
                            }
                            .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                            .sheet(isPresented: $showPhotoLibrary) {
                                ImagePicker(sourceType: .photoLibrary, selectedImage: self.$viewModel.image)
                            }
                            .sheet(isPresented: $showCamera) {
                                ImagePicker(sourceType: .camera, selectedImage: self.$viewModel.image)
                            }
                            .alert(LocalizedText.app_name.localized(), isPresented: $showPhotoPickerOption) {
                                Button(LocalizedText.photo_library.localized(), role: .destructive) {
                                    self.showPhotoLibrary = true
                                }
                                Button(LocalizedText.camera.localized(), role: .destructive) {
                                    if Utility().isCameraAvailable() == true {
                                        cameraManager.checkCameraPermission { isGranted, permissionStatus in
                                            if permissionStatus == .notDetermined {
                                                if isGranted {
                                                    self.showCamera = true
                                                }
                                            } else if permissionStatus != .notDetermined && isGranted {
                                                self.showCamera = true
                                            } else {
                                                viewModel.alertMessage = LocalizedText.go_to_settings_and_allow_the_required_permissions.localized()
                                                self.showingAlert = true
                                            }
                                        }
//                                        cameraManager.checkCameraPermission()
//                                        if cameraManager.cameraPermissionGranted {
//                                                self.showCamera = true
//                                            } else {
//                                                self.viewModel.alertMessage = LocalizedText.go_to_settings_and_allow_the_required_permissions.localized()
//                                                self.showingAlert = true
//                                            }
                                      
                                    } else {
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                            self.viewModel.alertMessage = LocalizedText.camera_is_not_available.localized()
                                            self.showingAlert = true
                                        }
                                    }
                                }
                                Button(LocalizedText.cancel.localized(), role: .cancel) {}
                            } message: {
                                Text(LocalizedText.choose_photo_by.localized())
                            }
                        })
                        //first_name
                        firstNameTextField
                        //last_name
                        lastNameTextField
                        //gender
                        TextFieldDropDownView(titleIcon: Image(.iconGender),frameTitleIcon: CGSize(width: 19, height: 20),title: LocalizedText.gender.localized().uppercased(),selectionOption: $genderOption, selectedOption: $viewModel.gender, tag: $viewModel.genderIndex)
                            .id(Field.genderField)
                        //company_name
                        companyNameTextField
                        //address
                        addressTextField
                        //apartment
                        apartmentzoneTextField
                        //additional_direction
                        additionalDirectionTextField
                        //city
                        cityTextField
                    })
                    .padding(.top, 10)
                    .padding(.horizontal,20.0)
                    .navigationBarHidden(true)
                    .padding(.bottom, keyboardObserver.isKeyboardVisible ? 20 : 0)
                }
                .onAppear {
                    self.scrollViewProxy = scrollViewProxy
                }
            }
        }
        
    }    
    
    private var editAccountNextBottomButton: some View {
            Button {
                actionSaveButton()
            } label: {
                Text(LocalizedText.save.localized().uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
//            .alert(isPresented: $showingAlert) {
//                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
//            }
            .padding(20.0)
    }
    
    //MARK: Function
    private var firstNameTextField: some View {   //FirstName Textfield
            VStack(spacing: 6.0) {
                HStack {
                    Image(.iconUser)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 14.0, height: 14.0)
                    Text(LocalizedText.first_name.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14.0))
                    Spacer()
                }
                HStack(spacing: 14.0) {
                            TextField(LocalizedText.enter_first_name.localized(), text: $viewModel.firstName, onEditingChanged: { (editingChanged) in
                               
                            })
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .keyboardType(.alphabet)
                            .focused($isFirstNameFocused)
                }
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            }
            .padding(0)
            .id(Field.firstNameField)
            .onTapGesture { isFirstNameFocused = true; scrollViewProxy?.scrollTo(Field.firstNameField) }
    }
    private var lastNameTextField: some View {   //LastName Textfield
            VStack(spacing: 6.0) {
                HStack(alignment: .top) {
                    Image(.iconUser)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 14.0, height: 14.0)
                    VStack(alignment: .leading) {
                        Text(LocalizedText.last_name.localized().uppercased())
                            .font(MeiFontMontserrat.bold(size: 14.0))
                        Text(LocalizedText.as_described_in_your_id_card.localized().uppercased())
                            .font(MeiFontMontserrat.bold(size: 10.0))
                    }
                    Spacer()
                }
                HStack(spacing: 14.0) {
                            TextField(LocalizedText.enter_last_name.localized(), text: $viewModel.lastName, onEditingChanged: { (editingChanged) in
                               
                            })
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .keyboardType(.alphabet)
                            .focused($isLastNameFocused)
                }
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            }
            .padding(0)
            .id(Field.lastNameField)
            .onTapGesture { isLastNameFocused = true; scrollViewProxy?.scrollTo(Field.lastNameField) }
    }
    private var companyNameTextField: some View {   //CompanyName Textfield
            VStack(spacing: 6.0) {
                HStack {
                    Image(.iconCompany)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 14.0, height: 14.0)
                    Text(LocalizedText.company_name.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14.0))
                    Spacer()
                }
                HStack(spacing: 14.0) {
                            TextField(LocalizedText.enter_company_name___.localized(), text: $viewModel.companyName, onEditingChanged: { (editingChanged) in
                               
                            })
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .keyboardType(.alphabet)
                            .focused($isCompanyNameFocused)
                }
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            }
            .padding(0)
            .id(Field.companyNameField)
            .onTapGesture { isCompanyNameFocused = true; scrollViewProxy?.scrollTo(Field.companyNameField) }
    }
    private var addressTextField: some View {   //Address Textfield
        VStack(spacing: 6.0) {
            HStack {
                Image(.iconAddress)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 13.0, height: 16.0)
                Text(LocalizedText.address.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 14.0))
                Spacer()
            }
            HStack(spacing: 14.0) {
                //                            TextField(LocalizedText.select_address.localized(), text: $viewModel.address, onEditingChanged: { (editingChanged) in
                //
                //                            })
                //                            .font(MeiFontMontserrat.medium(size: 13.0))
                //                            .keyboardType(.asciiCapable)
                //                            .focused($isAddressFocused)
//                if let place = selectedPlace {
//                    Text(place.formattedAddress ?? "Unkown")
//                        .font(MeiFontMontserrat.medium(size: 13.0))
//                        .onAppear{
////                            viewModel.city = place.name ?? ""
//                            viewModel.latitude = place.coordinate.latitude
//                            viewModel.longitude = place.coordinate.longitude
//                            viewModel.address = place.formattedAddress ?? ""
//                        }
//                        .onChange(of: selectedPlace) { newValue in
//                            if let place = newValue {
//                                viewModel.address = place.formattedAddress ?? ""
//                                viewModel.latitude = place.coordinate.latitude
//                                viewModel.longitude = place.coordinate.longitude
////                                viewModel.city = place.name ?? ""
//                            }
//                        }
//                        .frame(maxWidth: .infinity, alignment: .leading)
                if let place = autocompleteAddress {
                    Text(place.title)
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .onAppear{
                            print("place.address.countryName\(place.address.countryName)")
                            viewModel.city = place.address.city
                            viewModel.latitude = place.position.lat
                            viewModel.longitude = place.position.lng
                            viewModel.address = place.title
                            viewModel.addressCountry = place.address.countryName
                            viewModel.autocompleteAddress = place
                            viewModel.state = place.address.state
                            viewModel.district = place.address.district
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else if viewModel.address.isEmpty == false {
                    Text(viewModel.address)
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    Text(LocalizedText.select_address.localized())
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundStyle(Color(uiColor: .placeholderText))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                    .padding(.all, 1)
            )
            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
        }
        .padding(0)
        .id(Field.addressField)
        .onTapGesture { isAddressFocused = true; scrollViewProxy?.scrollTo(Field.addressField); isActiveHereAddressAutoCompleteView.toggle() }
//        .sheet(isPresented: $showingPlacePicker) {
//            PlacePickerView(selectedPlace: $selectedPlace)
//        }
        
    }
    private var apartmentzoneTextField: some View {   //Apartmentzone Textfield
            VStack(spacing: 6.0) {
                HStack {
                    Image(.iconApartmentzone)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 16.67, height: 16.67)
                    Text(LocalizedText.apartmentzone_Number.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14.0))
                    Spacer()
                }
                HStack(spacing: 14.0) {
                            TextField(LocalizedText.enter_apartment_zone.localized(), text: $viewModel.apartmentzone, onEditingChanged: { (editingChanged) in
                               
                            })
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .keyboardType(.asciiCapable)
                            .focused($isApartmentzoneFocused)
                }
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            }
            .padding(0)
            .id(Field.apartmentzoneField)
            .onTapGesture { isApartmentzoneFocused = true; scrollViewProxy?.scrollTo(Field.apartmentzoneField) }
    }
    private var additionalDirectionTextField: some View {   //AdditionalDirection Textfield
            VStack(spacing: 6.0) {
                HStack {
                    Image(.iconInfo)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 16.0, height: 16.0)
                    Text(LocalizedText.additional_directions.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14.0))
                    Spacer()
                }
                HStack(spacing: 14.0) {
                            TextField(LocalizedText.enter_directions.localized(), text: $viewModel.additionalDirection, onEditingChanged: { (editingChanged) in
                               
                            })
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .keyboardType(.asciiCapable)
                            .focused($isAdditionalDirectionFocused)
                }
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            }
            .padding(0)
            .id(Field.additionalDirectionField)
            .onTapGesture { isAdditionalDirectionFocused = true; scrollViewProxy?.scrollTo(Field.additionalDirectionField) }
    }
    private var cityTextField: some View {   //City Textfield
            VStack(spacing: 6.0) {
                HStack {
                    Image(.iconCity)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 16.0, height: 16.0)
                    Text(LocalizedText.city.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14.0))
                    Spacer()
                }
                HStack(spacing: 14.0) {
                            TextField(LocalizedText.enter_city.localized(), text: $viewModel.city, onEditingChanged: { (editingChanged) in
                               
                            })
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .keyboardType(.alphabet)
                            .focused($isCityFocused)
                }
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            }
            .padding(0)
            .id(Field.cityField)
            .onTapGesture { isCityFocused = true; scrollViewProxy?.scrollTo(Field.cityField) }
            .allowsHitTesting(false)
    }
    
    //MARK: Action
    
    //this function called when back button on tapped
    private func actionBackButton() {
        //back to previous view
        debugPrint("edit account: action back")
        self.dismiss()
    }
    
    //this function called when icon edit button on tapped
    private func actionEditAccountPhotoButton() {
        //show photo picker alert
        debugPrint("edit account: action edit account photo")
        self.showPhotoPickerOption = true
    }
    
    //this function called when save button on tapped.
    private func actionSaveButton() {
        debugPrint("edit account: action save button")
        hideKeyboard()
        if viewModel.validate() {
            viewModel.callEditAccountApi { status in
                isDismiss = status
                showingAlert = true
            }
        } else {
            showingAlert = true
        }
    }
    
}
