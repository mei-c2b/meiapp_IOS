//
//  SupplierAddBusinessInformationView.swift
//  MEI
//
//  Created by Visions  IOS on 19/07/24.
//

import SwiftUI

struct SupplierAddBusinessInformationView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = SupplierAddBusinessInformationViewModel()
    @State private var showingAlert = false
    @State private var isActiveSupplierPortfolioView = false

    @FocusState var isInformationFocused:Bool
    @FocusState var isNationalityFocused:Bool
    @FocusState var isDocumentTypeFocused:Bool
    @FocusState var isDocumentNumberFocused:Bool
    @FocusState var isDocumentFocused:Bool
    @FocusState var isOrganizationFocused:Bool
    @FocusState var isOrganizationDocNumberFocused:Bool
    @FocusState var isOrganizationDocumentFocused:Bool
    
    //MARK: View
    var body: some View {
        //ContentView
        VStack {
            NavigationLink(destination: EmptyView(), isActive: $isActiveSupplierPortfolioView) {
                EmptyView()
            }
            supplierAddInfoView
            supplierAddInfoTextFields
            supplierNextBottomButton
        }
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
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 6, height: 11)
                }
                .frame(width: 20)
                Spacer()
                Text(LocalizedText.add_information)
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
                        VStack(alignment: .leading,spacing: 6) {
                            HStack {
                                Text(LocalizedText.personalize_your_profile)
                                    .font(MeiFontMontserrat.extraBold(size: 22))
                                    .multilineTextAlignment(.center)
                                Spacer()
                            }
                            HStack {
                                TitleUnderlineView()
                                Spacer()
                            }
                        }
                        //information
                        TextEditorField(titleIcon: Image(.iconInfo),
                                        frameTitleIcon: CGSize(width: 16, height: 16),
                                        title: LocalizedText.information.uppercased(),
                                        text: $viewModel.information,
                                        placeholder: LocalizedText.add_something_about_you_and_your_experience
                        )
                        .id(Field.informationField)
                        .frame(height: 108)
                        //nationality
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconNationality),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.nationality.uppercased(),
                            text: $viewModel.nationality,
                            placeholder: LocalizedText.__Select__, 
                            rightButtonIcon: Image(.iconDown),
                            frameRightButtonIcon: CGSize(width: 9, height:4),
                            onRightButtonTap: {
                                print("nationality down button tapped")
                            }, 
                            rightIconColor: MeiColor.gray,
                            focusedField: isNationalityFocused
                        )
                        .id(Field.nationalityField)
                        //document_type
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconDocument),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.document_type.uppercased(),
                            text: $viewModel.documentType,
                            placeholder: LocalizedText.__Select__,
                            rightButtonIcon:Image(.iconDown),
                            frameRightButtonIcon: CGSize(width: 9, height:4),
                            onRightButtonTap: {
                                print("document_type down button tapped")
                            },
                            rightIconColor: MeiColor.gray,
                            focusedField: isDocumentTypeFocused
                        )
                        .id(Field.documentTypeField)
                        //document_number
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconDocument),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.document_number.uppercased(),
                            text: $viewModel.documentNumber,
                            placeholder: LocalizedText.enter_number__, focusedField: isDocumentNumberFocused
                        )
                        .id(Field.documentNumberField)
                        //document
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconDocument),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.document.uppercased(),
                            text: $viewModel.document,
                            placeholder: LocalizedText.upload_photo___, focusedField: isDocumentFocused
                        )
                        .id(Field.documentField)
                        //organization
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconOrganization),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.organization.uppercased(),
                            text: $viewModel.organization,
                            placeholder: LocalizedText.__Select__,
                            rightButtonIcon: Image(.iconDown),
                            frameRightButtonIcon: CGSize(width: 9, height:4),
                            onRightButtonTap: {
                                print("organization down button tapped")
                            },
                            rightIconColor: MeiColor.gray,
                            focusedField: isOrganizationFocused
                        )
                        .id(Field.organizationField)
                        //organization Doc Number
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconOrganization),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.organization_doc_number.uppercased(),
                            text: $viewModel.organizationDocNumber,
                            placeholder: LocalizedText.enter_doc_number___, focusedField: isOrganizationDocNumberFocused
                        )
                        .id(Field.organizationDocNumberField)
                        //organization document
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconOrganization),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.organization_document.uppercased(),
                            text: $viewModel.organizationDocument,
                            placeholder: LocalizedText.upload_photo___, focusedField: isOrganizationDocumentFocused
                        )
                        .id(Field.organizationDocumentField)
                    })
                    .padding(.top, 10)
                    .padding(.horizontal,20.0)
                    .navigationBarHidden(true)
                }
            }
        }
        
    }
    
    var supplierNextBottomButton: some View {
            Button {
                actionNextButton()
            } label: {
                Text(LocalizedText.next.uppercased())
                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                    .foregroundColor(MeiColor.white)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(LinearGradient.buttonGradient)
            .clipShape(RoundedRectangle(cornerRadius: 7.0))
            .alert(isPresented: $showingAlert) {
                Alert(title: Text(LocalizedText.alert.capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.uppercased())))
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
        self.isActiveSupplierPortfolioView = true
    }
    
}

#Preview {
    SupplierAddBusinessInformationView()
}
