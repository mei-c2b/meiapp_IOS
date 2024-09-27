//
//  SupplierAddInformationView.swift
//  MEI
//
//  Created by Visions  IOS on 19/07/24.
//

import SwiftUI

struct SupplierAddInformationView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = SupplierAddInformationViewModel()
    @State private var showingAlert = false
    @State private var isActiveSupplierAddBusinessInformationView = false
    
    @FocusState var isFirstNameFocused:Bool
    @FocusState var isLastNameFocused:Bool
    @FocusState var isGenderFocused:Bool
    @State private var gender: String?
    @State private var genderIndex: Int?
    var genderOption = [
        "Male".localized(),
        "Female".localized(),
        "Other".localized()
       ]
    @FocusState var isCompanyNameFocused:Bool
    @FocusState var isAddressFocused:Bool
    @FocusState var isApartmentzoneFocused:Bool
    @FocusState var isAdditionalDirectionFocused:Bool
    @FocusState var isCityFocused:Bool
    
    @ObservedObject var keyboard: KeyboardObserver = KeyboardObserver()

    //MARK: View
    var body: some View {
        //ContentView
//        NavigationLink(destination: SupplierAddBusinessInformationView(), isActive: $isActiveSupplierAddBusinessInformationView) {
//            EmptyView()
//        }
        VStack {
//            NavigationLink(destination: SupplierPortfolioView(), isActive: $isActiveSupplierAddBusinessInformationView) {
//                EmptyView()
//            }
            NavigationLink(destination: SupplierAddBusinessInformationView(), isActive: $isActiveSupplierAddBusinessInformationView){
                EmptyView()
            }
            supplierAddInfoView
            supplierAddInfoTextFields
            if keyboard.height <= 0 {
                supplierNextBottomButton
            }
        }
//        .ignoresSafeArea(.keyboard)
        .onTapGesture {
            //hide keyboard outside on view tapped
//            hideKeyboard()
        }
    }
    
    var supplierAddInfoView: some View {
        VStack {
            HStack(spacing: 20) {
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
                Text(LocalizedText.add_information.localized())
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
    
    var supplierAddInfoTextFields: some View {
        ZStack {
            ScrollViewReader { reader in
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 29, content: {
                        HStack(content: {
                            Image(.placeholderProfile)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .background(MeiColor.white)
                                .clipShape(Circle())
                                .overlay {
                                    Circle()
                                        .stroke(MeiColor.white, lineWidth: 3.0)
                                }
                                .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                                .frame(width: 103, height: 103)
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
                        TextFieldDropDownView(titleIcon: Image(.iconGender),frameTitleIcon: CGSize(width: 19, height: 20),title: LocalizedText.gender.localized().uppercased(),selectionOption: genderOption, selectedOption: $gender, tag: $genderIndex)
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
                            title: LocalizedText.additional_directions.localized().uppercased(),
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
    
    var supplierNextBottomButton: some View {
       
            Button {
                actionNextButton()
            } label: {
                Text(LocalizedText.next.localized().uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .contentShape(Rectangle())
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
            .alert(isPresented: $showingAlert) {
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
            }
            .padding(20.0)
            
    }

    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //back to previous view
        debugPrint("action back")
        self.dismiss()
    }
    //this function called when next button on tapped.
    func actionNextButton() {
        debugPrint("action next button")
        hideKeyboard()
        self.isActiveSupplierAddBusinessInformationView = true
    }
    
}

#Preview {
    SupplierAddInformationView()
}
