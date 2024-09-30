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
        NavigationLink(destination: SupplierPortfolioView(), isActive: $isActiveSupplierPortfolioView) {
            EmptyView()
        }
        VStack {
            supplierAddInfoView
            supplierAddInfoTextFields
            supplierDocumentStatus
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
                        VStack(alignment: .leading,spacing: 6) {
                            HStack {
                                Text(LocalizedText.personalize_your_profile.localized())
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
                                        title: LocalizedText.information.localized().uppercased(),
                                        text: $viewModel.information,
                                        placeholder: LocalizedText.add_something_about_you_and_your_experience.localized()
                        )
                        .id(Field.informationField)
                        .frame(height: 108)
                        //nationality
                        TextFieldDropDownView(titleIcon: Image(.iconNationality),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.nationality.localized().uppercased(),selectionOption: viewModel.selectionNationality, selectedOption: $viewModel.nationality, tag: $viewModel.nationalityIndex)
                        .id(Field.nationalityField)
                        //document_type
                        TextFieldDropDownView(titleIcon: Image(.iconDocument),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.document_type.localized().uppercased(),selectionOption: viewModel.selectionDocumentType, selectedOption: $viewModel.documentType, tag: $viewModel.documentTypeIndex)
                        .id(Field.documentTypeField)
                        //document_number
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconDocument),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.document_number.localized().uppercased(),
                            text: $viewModel.documentNumber,
                            placeholder: LocalizedText.enter_doc_number___.localized(), focusedField: isDocumentNumberFocused
                        )
                        .id(Field.documentNumberField)
                        //document
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconDocument),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.document.localized().uppercased(),
                            text: $viewModel.document,
                            placeholder: LocalizedText.upload_photo___.localized(), focusedField: isDocumentFocused
                        )
                        .id(Field.documentField)
                        //organization
                        TextFieldDropDownView(titleIcon: Image(.iconOrganization),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.organization.localized().uppercased(),selectionOption: viewModel.selectionOrganization, selectedOption: $viewModel.organization, tag: $viewModel.organizationIndex)
                        .id(Field.organizationField)
                        //organization Doc Number
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconOrganization),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.organization_doc_number.localized().uppercased(),
                            text: $viewModel.organizationDocNumber,
                            placeholder: LocalizedText.enter_org__doc_number___.localized(), focusedField: isOrganizationDocNumberFocused
                        )
                        .id(Field.organizationDocNumberField)
                        //organization document
                        TextFieldWithIconButtons(
                            titleIcon: Image(.iconOrganization),
                            frameTitleIcon: CGSize(width: 16, height: 16),
                            title: LocalizedText.organization_document.localized().uppercased(),
                            text: $viewModel.organizationDocument,
                            placeholder: LocalizedText.upload_photo___.localized(), focusedField: isOrganizationDocumentFocused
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
    
    var supplierDocumentStatus: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(.iconInfo2)
                .renderingMode(.template)
                .aspectRatio(contentMode: .fit)
                .frame(width: 20,height: 20)
                .tint(MeiColor.black)
            Text(LocalizedText.documents_approval_pending.localized())
                .font(MeiFontMontserrat.semiBold(size: 13.0))
                .foregroundColor(MeiColor.black)
                .padding(.horizontal,2)
            Spacer()
        }
        .padding(EdgeInsets(top: 20, leading: 20, bottom: 0, trailing: 20))
    }
    
    var supplierNextBottomButton: some View {
            Button {
                actionNextButton()
            } label: {
                Text(LocalizedText.next.localized().uppercased())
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
            .padding(20.0)
    }

    //MARK: Action
    
    //this function called when back button on tapped
    func actionBackButton() {
        //back to previous view
        debugPrint("supplier add business information: action back")
        self.dismiss()
    }
    //this function called when next button on tapped.
    func actionNextButton() {
        debugPrint("supplier add business information: action next button")
        hideKeyboard()
        if viewModel.validate() {
            viewModel.callSupplierAddInformationApi { status in
                showingAlert = !status
                self.isActiveSupplierPortfolioView = status
            }
        } else {
            showingAlert = true
        }
       
    }
    
}

#Preview {
    SupplierAddBusinessInformationView()
}
