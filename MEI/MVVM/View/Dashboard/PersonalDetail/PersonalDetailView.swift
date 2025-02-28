//
//  PersonalDetailView.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import SwiftUI

struct PersonalDetailView: View {
    
    //MARK: Property
    @EnvironmentObject var appRootManager: AppRootManager
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = PersonalDetailViewModel()
    @State private var showingAlert = false
//    @State private var isActiveDashboardView = false
    
    @FocusState var isFirstNameFocused:Bool
    @FocusState var isLastNameFocused:Bool
    @FocusState var isGenderFocused:Bool
    @State var genderOption = [
        LocalizedText.male.localized(),
        LocalizedText.female.localized(),
        LocalizedText.not_identified.localized()
       ]
    @FocusState var isCompanyNameFocused:Bool
    @FocusState var isAddressFocused:Bool
    @FocusState var isApartmentzoneFocused:Bool
    @FocusState var isAdditionalDirectionFocused:Bool
    @FocusState var isCityFocused:Bool

    //MARK: View
    var body: some View {
        
        //ContentView
        ZStack {
            VStack {
//                if #available(iOS 16.0, *) {
//                    VStack{
//                        
//                    }.navigationDestination(isPresented: $isActiveDashboardView) {
//                        DashboardView()
//                    }
//                } else {
//                    NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView) {
//                        EmptyView()
//                    }
//                }
                VStack{
                    //TopView : back button view
                    HStack {
                        Image(.iconBack)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 6, height: 11)
                        Spacer()
                    }
                    .frame(height: 21, alignment: Alignment.leading)
                    .onTapGesture {
                        actionBack()
                    }
                    .padding(20)
                }
                .frame(height: 60.0)
                ZStack {
                    GeometryReader{ gr_main in
                        ScrollViewReader { reader in
                            ScrollView(showsIndicators: false) {
                                VStack(spacing: 0, content: {
                                    Spacer()
                                        .frame(height: 52.0)
                                    //SignupView : title and subtitle
                                    Text(LocalizedText.personal_details.localized())
                                        .font(MeiFontMontserrat.extraBold(size: 22))
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 30.0)
                                    Spacer().frame(height: 6.0)
                                    TitleUnderlineView()
                                    Spacer().frame(height: 15.0)
                                    Text(LocalizedText.fill_your_personal_details.localized())
                                        .font(MeiFontMontserrat.medium(size: 15.0))
                                        .foregroundColor(MeiColor.gray)
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 30.0)
                                    VStack {
                                        Spacer()
                                            .frame(height: 74.0)
                                        VStack(spacing: 29.0) {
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
                                            lastName
//                                            TextFieldWithIconButtons(
//                                                titleIcon: Image(.iconUser),
//                                                frameTitleIcon: CGSize(width: 14, height: 14),
//                                                title: LocalizedText.last_name.localized().uppercased() + " \n" + LocalizedText.as_described_in_your_id_card.localized().uppercased(),
//                                                text: $viewModel.lastName,
//                                                placeholder: LocalizedText.enter_last_name.localized(), focusedField: isLastNameFocused
//                                            )
//                                            .id(Field.lastNameField)
                                            //gender
                                            TextFieldDropDownView(titleIcon: Image(.iconGender),frameTitleIcon: CGSize(width: 19, height: 20),title: LocalizedText.gender.localized().uppercased(),selectionOption: $genderOption, selectedOption: $viewModel.gender, tag: $viewModel.genderIndex)
                                                .id(Field.genderField)
                                            //company_name
                                            TextFieldWithIconButtons(
                                                titleIcon: Image(.iconCompany),
                                                frameTitleIcon: CGSize(width: 17, height: 17),
                                                title: LocalizedText.company_name.localized().uppercased(),
                                                text: $viewModel.companyName,
                                                placeholder: LocalizedText.enter_company_name___.localized(), focusedField: isCompanyNameFocused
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
                                            //                                                        title: LocalizedText.address.uppercased(),
                                            //                                                        text: $viewModel.address,
                                            //                                                        placeholder: LocalizedText.select_address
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
                                        }
                                        .padding(.horizontal,20.0)
                                        Spacer()
                                            .frame(minHeight: 100.0)
                                    }
                                })
                                .navigationBarHidden(true)
                                .frame(minHeight: gr_main.size.height)
                            }
                        }
                    }
                    
                }
                VStack(spacing: 0.0) {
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
                    .alert(isPresented: $showingAlert) {
                        Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
                    }
                }
                .padding(20.0)
                
            }
            .onTapGesture {
                //hide keyboard outside on view tapped
                hideKeyboard()
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    //MARK: Function
  
    var lastName: some View {
        VStack(spacing: 6.0) {
            HStack(alignment: .top) {
            
                Image(.iconUser)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 14, height: 14)
                VStack(alignment: .leading) {
                    Text(LocalizedText.last_name.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 14.0))
                    Text(LocalizedText.as_described_in_your_id_card.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 10.0))
                    
                }
                Spacer()
            }
            HStack(spacing: 14.0) {
                    if #available(iOS 17.0, *) {
                        TextField(LocalizedText.enter_last_name.localized(), text: $viewModel.lastName, onEditingChanged: { (editingChanged) in
                        })
                        .focusable(isLastNameFocused)
                        .font(MeiFontMontserrat.medium(size: 13.0))
                    } else {
                        TextField(LocalizedText.enter_last_name.localized(), text: $viewModel.lastName, onEditingChanged: { (editingChanged) in
                        })
                        .font(MeiFontMontserrat.medium(size: 13.0))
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
        .id(Field.lastNameField)
    }
    
    //MARK: Action
    
    //this function called when back button onTapGesture call
    func actionBack() {
        //back to previous view
        debugPrint("action back")
        self.dismiss()
    }
    //this function called when save button on tapped.
    func actionSaveButton() {
        debugPrint("action save button")
        hideKeyboard()
        if (viewModel.validate() == true) {
            //navigate to Main screen
            viewModel.callUpdateUserApi { status in
//                self.isActiveDashboardView = status
                appRootManager.currentRoot = .dashboard
                self.showingAlert = !status
            }
        } else {
            self.showingAlert = true
        }
    }
    
}

#Preview {
    PersonalDetailView()
}
