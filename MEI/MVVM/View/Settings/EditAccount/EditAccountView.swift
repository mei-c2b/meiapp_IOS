//
//  EditAccountView.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import SwiftUI

struct EditAccountView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = EditAccountViewModel()
    @State private var showingAlert = false
 
    
    @FocusState var isFirstNameFocused:Bool
    @FocusState var isLastNameFocused:Bool
    @FocusState var isGenderFocused:Bool
    @State private var gender: String?
    var genderOption = [
           "Male",
           "Female",
           "Other"
       ]
    @FocusState var isCompanyNameFocused:Bool
    @FocusState var isAddressFocused:Bool
    @FocusState var isApartmentzoneFocused:Bool
    @FocusState var isAdditionalDirectionFocused:Bool
    @FocusState var isCityFocused:Bool
    
    @ObservedObject var keyboard: KeyboardObserver = KeyboardObserver()
    
    //photo picker property
    @State private var image = UIImage(named: "placeholder_profile")!
    @State private var showPhotoPickerOption = false
    @State private var showPhotoLibrary = false
    @State private var showCamera = false

    //MARK: View
    var body: some View {
        //ContentView
//        NavigationLink(destination: SupplierAddBusinessInformationView(), isActive: $isActiveSupplierAddBusinessInformationView) {
//            EmptyView()
//        }
        VStack {
            editAccountHeader
            editAccountTextFields
            if keyboard.height <= 0 {
                editAccountNextBottomButton
            }
        }
//        .ignoresSafeArea(.keyboard)
        .onTapGesture {
            //hide keyboard outside on view tapped
//            hideKeyboard()
        }
        .alert(isPresented: $showingAlert) {
            Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
        }
    }
    
    var editAccountHeader: some View {
        VStack {
            HStack(spacing: 20) {
                Button {
                    actionBackButton()
                } label: {
                    Image(.iconBack)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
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
    
    var editAccountTextFields: some View {
        ZStack {
            ScrollViewReader { reader in
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 29, content: {
                        HStack(content: {
                            Image(uiImage: self.image)
                                .resizable()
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
                                        ImagePicker(sourceType: .photoLibrary, selectedImage: self.$image)
                                }
                                .sheet(isPresented: $showCamera) {
                                        ImagePicker(sourceType: .camera, selectedImage: self.$image)
                                }
                                .alert("MEI App", isPresented: $showPhotoPickerOption) {
                                    Button("Photo Library", role: .destructive) {
                                        self.showPhotoLibrary = true
                                    }
                                    Button("Camera", role: .destructive) {
                                        if Utility().isCameraAvailable() == true {
                                            self.showCamera = true
                                        } else {
                                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                                self.viewModel.alertMessage = "Camera is not available."
                                                self.showingAlert = true
                                            }
                                        }
                                    }
                                    Button(LocalizedText.cancel.localized(), role: .cancel) {}
                                } message: {
                                    Text("Choose Photo By")
                                }
                            
                        })
                        //first_name
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconUser),
                            frameTitleIcon: CGSize(width: 14, height: 14),
                            title: LocalizedText.first_name.localized().uppercased(),
                            text: $viewModel.firstName,
                            placeholder: LocalizedText.enter_first_name.localized(), onEditingChanged: { (editingChanged) in
                                if editingChanged {
                                    print("first_name TextField focused")
                                } else {
                                    print("first_name TextField focus removed")
                                    isLastNameFocused = true
                                    //                                                    reader.scrollTo(Field.lastNameField)
                                }
                            }, focusedField: isFirstNameFocused)
                        .id(Field.firstNameField)
                        //last_name
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconUser),
                            frameTitleIcon: CGSize(width: 14, height: 14),
                            title: LocalizedText.last_name.localized().uppercased(),
                            text: $viewModel.lastName,
                            placeholder: LocalizedText.enter_last_name.localized(), focusedField: isLastNameFocused
                        )
                        .id(Field.lastNameField)
                        //gender
                        TextFieldDropDownView(titleIcon: Image(.iconGender),frameTitleIcon: CGSize(width: 19, height: 20),title: LocalizedText.gender.localized().uppercased(),selectionOption: genderOption, selectedOption: $gender)
                            .id(Field.genderField)
                        //company_name
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconCompany),
                            frameTitleIcon: CGSize(width: 17, height: 17),
                            title: LocalizedText.company_name.localized().uppercased(),
                            text: $viewModel.companyName,
                            placeholder: LocalizedText.enter_company_name.localized(), focusedField: isCompanyNameFocused
                        )
                        .id(Field.companyNameField)
                        //address
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconAddress),
                            frameTitleIcon: CGSize(width: 13, height: 16),
                            title: LocalizedText.address.localized().uppercased(),
                            text: $viewModel.address,
                            placeholder: LocalizedText.select_address.localized(), focusedField: isCompanyNameFocused
                        )
                        .id(Field.addressField)
                        //                                        TextEditorField(titleIcon: Image(.iconAddress),
                        //                                                        frameTitleIcon: CGSize(width: 13, height: 16),
                        //                                                        title: LocalizedText.address.localized().uppercased(),
                        //                                                        text: $viewModel.address,
                        //                                                        placeholder: LocalizedText.select_address.localized()
                        //                                        )
                        //                                        .id(Field.addressField)
                        //apartment
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconApartmentzone),
                            frameTitleIcon: CGSize(width: 16.67, height: 16.67),
                            title: LocalizedText.apartmentzone_Number.localized().uppercased(),
                            text: $viewModel.apartmentzone,
                            placeholder: LocalizedText.enter_apartment_zone.localized(), focusedField: isApartmentzoneFocused
                        )
                        .id(Field.apartmentzoneField)
                        //additional_direction
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconInfo),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.additional_direction.localized().uppercased(),
                            text: $viewModel.additionalDirection,
                            placeholder: LocalizedText.enter_directions.localized(), focusedField: isAdditionalDirectionFocused
                        )
                        .id(Field.additionalDirectionField)
                        //city
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconCity),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.city.localized().uppercased(),
                            text: $viewModel.city,
                            placeholder: LocalizedText.enter_city.localized(), focusedField: isCityFocused
                        )
                        .id(Field.cityField)
                    })
                    .padding(.top, 10)
                    .padding(.horizontal,20.0)
                    .navigationBarHidden(true)
//                    .onAppear{
//                        self.keyboard.addObserver()
//                    }.onDisappear {
//                        self.keyboard.removeObserver()
//                    }
//                    .padding(.bottom, keyboard.height > 0 ? (keyboard.height - 90) : keyboard.height)
                }
            }
        }
        
    }
    
    var editAccountNextBottomButton: some View {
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

    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //back to previous view
        debugPrint("action back")
        self.dismiss()
    }
    //this function called when icon edit button on tapped
    func actionEditAccountPhotoButton() {
        //show photo picker alert
        debugPrint("action edit account photo")
        self.showPhotoPickerOption = true
    }
    
    //this function called when save button on tapped.
    func actionSaveButton() {
        debugPrint("action save button")
        hideKeyboard()
        viewModel.callEditAccountApi { status in
            if status {
               
            }
        }
    }
    
}

#Preview {
    EditAccountView()
}
