//
//  SupplierAddBusinessInformationView.swift
//  MEI
//
//  Created by Visions  IOS on 19/07/24.
//

import SwiftUI
import Photos
    
struct SupplierAddBusinessInformationView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var viewModel = SupplierAddBusinessInformationViewModel()
    @State private var showingAlert = false
    @State private var isActiveSupplierPortfolioView = false
    @State private var isActiveSelectNationality = false
//    @State private var selectedImage: UIImage? = nil
    @State private var showImagePicker = false
    @State private var showOrgannizationImagePicker = false

    @FocusState var isInformationFocused:Bool
    @FocusState var isNationalityFocused:Bool
    @FocusState var isDocumentTypeFocused:Bool
    @FocusState var isDocumentNumberFocused:Bool
    @FocusState var isDocumentFocused:Bool
    @FocusState var isOrganizationFocused:Bool
    @FocusState var isOrganizationDocNumberFocused:Bool
    @FocusState var isOrganizationDocumentFocused:Bool
    
    @State private var scrollViewProxy:ScrollViewProxy?
    
    @State var isPersonalInfoFlow: Bool = false
    @State var countryName: String = ""
    
    @State var nationality: String?
    @State var nationalityIndex: Int?
    @State var selectionNationalityString: [String] = []
    @State private var isLoaded: Bool = false
    @State private var isSave: Bool = false
    @State private var isNext: Bool = false
    @StateObject private var keyboardObserver = KeyboardObserver()
    @State var isBuyServiceFlow: Bool = false
    @State private var hasDirectAccess: Bool = false
    
    @State var autocompleteAddress: HereLookup?
    
  
    
    //MARK: View
    var body: some View {
        //ContentView
        ZStack {
//            if isPersonalInfoFlow == false {
//                NavigationLink(destination: SupplierPortfolioView(), isActive: $isActiveSupplierPortfolioView) {
//                    EmptyView()
//                }
//            }
//            NavigationLink(destination: SelectNationality(selectionOption: $selectionNationalityString, selectedOption: $nationality, tag: $nationalityIndex), isActive: $isActiveSelectNationality) {
//                EmptyView()
//            }
            VStack {
//                supplierAddInfoView
//                supplierAddInfoTextFields
//                if keyboardObserver.isKeyboardVisible == false {
//                    if viewModel.documentStatus.isEmpty == false {
//                        supplierDocumentStatus
//                    }
//                    supplierNextBottomButton
//                }
                if #available(iOS 16.0, *) {
                    mainview
                        .navigationDestination(isPresented: $isActiveSupplierPortfolioView) {
                            SupplierPortfolioView(hasDirectAccess: $hasDirectAccess)
                        }
                        .navigationDestination(isPresented: $isActiveSelectNationality) {
                            SelectNationality(selectionOption: $selectionNationalityString, selectedOption: $nationality, tag: $nationalityIndex)
                        }
                } else {
                    if isPersonalInfoFlow == false {
                        NavigationLink(destination: SupplierPortfolioView(hasDirectAccess: $hasDirectAccess), isActive: $isActiveSupplierPortfolioView) {
                            EmptyView()
                        }
                    }
                    NavigationLink(destination: SelectNationality(selectionOption: $selectionNationalityString, selectedOption: $nationality, tag: $nationalityIndex), isActive: $isActiveSelectNationality) {
                        EmptyView()
                    }
                    mainview
                }
            }
            .task {
                if isLoaded == false {
                    isLoaded = true
                    //                viewModel.callCountriesApi { status in
                    viewModel.callNationalitiesApi { statusNationalities in
                        showingAlert = false
                        //                    showingAlert = !statusNationalities
                        DispatchQueue.main.async {
                            selectionNationalityString = viewModel.selectionNationalityString
                            nationality = viewModel.nationality
                            nationalityIndex = viewModel.nationalityIndex
                        }
//                        viewModel.callDocumentTypeApi { statusDocument in
                            //                        showingAlert = !statusDocument
                            viewModel.callPersonalizeUserInfoApi { statusPersonalizeUser in
                                showingAlert = false
                                //                            showingAlert = !statusPersonalizeUser
                                print("Before access update: \(hasDirectAccess)")
                                self.hasDirectAccess = viewModel.hasDirectAccess
                                print("After access update: \(hasDirectAccess)")
                                print("viewModel.organizationId \(viewModel.organizationId)")
                                viewModel.callOrganizationsApi(countryName: countryName, previousSelectedID: viewModel.organizationId) { statusOrganizations in
                                    //                                showingAlert = !statusOrganizations
//                                    if !statusOrganizations || !statusPersonalizeUser || !statusDocument || !statusNationalities {
                                    if !statusOrganizations || !statusPersonalizeUser || !statusNationalities {
//                                        showingAlert = true
                                    }
                                    showingAlert = false
                                }
                                print("After access update: \(hasDirectAccess)")
                                if viewModel.hasDirectAccess {
                                    viewModel.userIntrectionOrgDocNo = false
                                    viewModel.userIntrectionOrg = false
                                    if let status = viewModel.userPersonalizeInfo?.hasDocument {
                                        if (viewModel.userPersonalizeInfo?.organizationDocumentImg ?? "").isEmpty {
                                            viewModel.userIntrectionOrgDoc = status
                                        } else {
                                            viewModel.userIntrectionOrgDoc = false
                                        }
                                    }
                                }
                            }
//                        }
                    }
                }
            }
            .onAppear{
                if isLoaded {
                    if nationality?.isEmpty == false {
                        viewModel.selectionNationalityString = selectionNationalityString
                        viewModel.nationality = nationality
                        viewModel.nationalityIndex = nationalityIndex
                    }
                }
            }
            .onTapGesture {
                //hide keyboard outside on view tapped
                //            hideKeyboard()
            }
            if viewModel.isLoading {
                SpinnerView()
            }
        }
    }
    
    private var mainview: some View {
        VStack {
            supplierAddInfoView
            supplierAddInfoTextFields
            if keyboardObserver.isKeyboardVisible == false {
                if viewModel.documentStatus.isEmpty == false {
                    supplierDocumentStatus
                }
                supplierNextBottomButton
            }
        }
    }
    
    var supplierAddInfoView: some View {
        HStack(spacing: 0.0) {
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
              
                Text(LocalizedText.add_information.localized())
                    .font(MeiFontMontserrat.bold(size: 15))
                    .foregroundColor(MeiColor.black)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.trailing, 20)
                    .lineLimit(1)
            }
            .padding(.horizontal,20)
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
                                        placeholder: LocalizedText.add_something_about_you_and_your_experience.localized(),
                                        isInputActive: _isInformationFocused,
                                        characterLimit: 250
                        )
                        .id(Field.informationField)
                        .frame(height: 108)
                        .onTapGesture { isInformationFocused = true; scrollViewProxy?.scrollTo(Field.informationField) }
                        //nationality
                        nationalityTextField
//                        //document_type
//                        TextFieldDropDownView(titleIcon: Image(.iconDocument),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.document_type.localized().uppercased(),selectionOption: $viewModel.selectionDocumentTypeString, selectedOption: $viewModel.documentType, tag: $viewModel.documentTypeIndex)
//                        .id(Field.documentTypeField)
//                        //document_number
//                        documentNumberTextField
//                        //document
//                        documentTextField
                        
                        
                        //organization
                        organizationTextField
                            .allowsHitTesting(viewModel.userIntrectionOrg)
                      
//                        //organization
//                        TextFieldDropDownView(titleIcon: Image(.iconOrganization),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.organization.localized().uppercased(),selectionOption: $viewModel.selectionOrganizationString, selectedOption: $viewModel.organization, tag: $viewModel.organizationIndex, callbackSelectionOptionEmpty: {
//                            viewModel.callOrganizationsApi(compilation: { status, model in
////                                showingAlert = !status
//                                if (model as! [String]).count > 0 {
//                                    viewModel.selectionOrganizationString = model as! [String]
//                                }
//                            })
//                           
//                        })
//                        .id(Field.organizationField)
////                        Text("NOT SELECTEDBLE UI MADE")
//                        .onTapGesture {
//                            print("test")
////                            viewModel.selectionOrganizationString.append("testcase")
//                        }
                        //organization Doc Number
                        organizationDocNumberTextField
                            .allowsHitTesting(viewModel.userIntrectionOrgDocNo)
                        //organization document
                        organizationDocumentTextField
                            .allowsHitTesting(viewModel.userIntrectionOrgDoc)
                    })
                    .padding(.top, 10)
                    .padding(.horizontal,20.0)
                    .navigationBarHidden(true)
                    .onChange(of: viewModel.organization) { newValue in
                        let value = (newValue ?? "").lowercased()
                        if let index = viewModel.organizationIndex {
                            viewModel.hasDocument = viewModel.selectionOrganization[index].has_document
                        }
                        if value.isEmpty || value == "none"  {
                            viewModel.organizationDocNumber = ""
                            actionRemoveOrganizationDocumentButton()
                            viewModel.userIntrectionOrgDocNo = false
                            viewModel.userIntrectionOrgDoc = false
                        } else {
                            if viewModel.userIntrectionOrg {
                                viewModel.userIntrectionOrgDocNo = true
                                viewModel.userIntrectionOrgDoc = true
                            } else {
//                                if let status = viewModel.userPersonalizeInfo?.hasDocument {
//                                    viewModel.userIntrectionOrgDoc = status
//                                }
                            }
                        }
                    }
                }
                .onAppear{
                    self.scrollViewProxy = reader
                }
            }
        }
        
    }
    
    private var nationalityTextField: some View {   //Nationality Textfield
        
//        TextFieldDropDownView(titleIcon: Image(.iconNationality),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.nationality.localized().uppercased(),userIntrection: false, selectionOption: $viewModel.selectionNationalityString, selectedOption: $viewModel.nationality, tag: $viewModel.nationalityIndex)
//            .onTapGesture {
//                isActiveSelectNationality = true
//            }
//        .id(Field.nationalityField)
//        .onChange(of: viewModel.nationality) { newValue in
//            viewModel.clearOrganization()
//            viewModel.callOrganizationsApi(countryName: countryName) { status in
//                showingAlert = !status
//            }
//        }
        
        VStack(spacing: 6.0) {
            HStack {
                Image(.iconNationality)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16.0, height: 16.0)
                Text(LocalizedText.nationality.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 14.0))
                Spacer()
            }
            
            HStack(spacing: 10.0) {
                HStack(spacing: 14.0) {
                    if viewModel.nationality?.isEmpty == false {
                        Text(viewModel.nationality!)
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .lineLimit(1)
                    } else {
                        Text(LocalizedText.__Select__.localized())
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundStyle(Color(uiColor: .gray))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    Spacer()
                    Image(.iconDown)
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
//                        .tint(Color.gray)
                        .foregroundStyle(Color.gray)
                        .frame(width: 9, height: 4)
                        .rotationEffect(Angle(degrees: 0))
                }
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
                .onTapGesture {
                    isNationalityFocused = true
                    scrollViewProxy?.scrollTo(Field.nationalityField);
                    hideKeyboard()
                    isActiveSelectNationality = true;
                }
//                .onChange(of: viewModel.nationality) { newValue in
//                    viewModel.clearOrganization()
//                    viewModel.callOrganizationsApi(countryName: countryName) { status in
//                        showingAlert = !status
//                    }
//                }
            }
        }
        .padding(0)
        .id(Field.nationalityField)
    }
    
    private var organizationTextField: some View {   //Organization Textfield
        VStack {
            HStack(spacing: 10.0) {
                TextFieldDropDownView(titleIcon: Image(.iconOrganization),frameTitleIcon: CGSize(width: 16, height: 16),title: LocalizedText.organization.localized().uppercased(),opacity: viewModel.userIntrectionOrg ? 1.0 : 0.5 ,selectionOption: $viewModel.selectionOrganizationString, selectedOption: $viewModel.organization, tag: $viewModel.organizationIndex)
//                                if viewModel.organization != nil {
//                                    VStack(spacing: 0.0) {
//                                        Spacer()
//                                        Button {
//                                            actionRemoveOrganizationButton()
//                                        } label: {
//                                            Image("icon_close2")
//                                                .frame(width: 44, height: 44)
//                                                .aspectRatio(contentMode: .fit)
//                                        }
//                                        .frame(width: 44,height: 44)
//                                        .background(LinearGradient.buttonGradient)
//                                        .clipShape(RoundedRectangle(cornerRadius: 7.0))
//                                    }
//                                }
            }
//            .opacity(viewModel.userIntrectionOrg ? 1.0 : 0.5)
//                            if viewModel.organization != nil {
//                HStack {
//                    Spacer()
//                    Button {
//                        actionRemoveOrganizationButton()
//                    } label: {
//                        ZStack {
//                            Image("delete")
//                                .tint(.white)
//                                .frame(width: 20, height: 20)
//                                .aspectRatio(contentMode: .fit)
//                        }
//                        .frame(width: 22,height: 22)
//                    }
//                }
            
            if viewModel.userIntrectionOrg == false {
                managedExternallyMessage
            }
            
//                            }
            
        }
    }
    
    private var documentTextField: some View {   //Document Textfield
        VStack(spacing: 6.0) {
            HStack {
                Image(.iconDocument)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16.0, height: 16.0)
                Text(LocalizedText.document.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 14.0))
                Spacer()
            }
            HStack(spacing: 14.0) {
                if viewModel.selectedDocument != nil || viewModel.selectedDocumentUrl != nil {
                    Text(viewModel.document)
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .lineLimit(1)
                } else {
                    Text(LocalizedText.upload_photo___.localized())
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
            .onTapGesture { isDocumentFocused = true; scrollViewProxy?.scrollTo(Field.documentField); showImagePicker.toggle(); hideKeyboard() }
            .sheet(isPresented: $showImagePicker) {
                FixImageCropPicker(image: $viewModel.selectedDocument, cropSize: CGSize(width: 300, height: 300)) { croppedImage in
                    if let croppedImage = croppedImage {
                        self.viewModel.selectedDocument = croppedImage
                        self.viewModel.document = croppedImage.description
                    }
                }.id(viewModel.selectedDocument)
            }
        }
        .padding(0)
        .id(Field.documentField)
    }
    private var documentNumberTextField: some View {   //DocumentNumber Textfield
        VStack(spacing: 6.0) {
            HStack {
                Image(.iconDocument)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16.0, height: 16.0)
                Text(LocalizedText.document_number.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 14.0))
                Spacer()
            }
            HStack(spacing: 14.0) {
                TextField(LocalizedText.enter_doc_number___.localized(), text: $viewModel.documentNumber, onEditingChanged: { (editingChanged) in
                    
                })
                .font(MeiFontMontserrat.medium(size: 13.0))
                .keyboardType(.alphabet)
                .focused($isDocumentNumberFocused)
            }
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                    .padding(.all, 1)
            )
            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            .onTapGesture { isDocumentNumberFocused = true; scrollViewProxy?.scrollTo(Field.documentNumberField) }
        }
        .padding(0)
        .id(Field.documentNumberField)
    }
    private var organizationDocNumberTextField: some View {   //OrganizationDocNumber Textfield
        VStack(spacing: 6.0) {
            HStack {
                Image(.iconOrganization)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16.0, height: 16.0)
                Text(LocalizedText.organization_identification_number.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 14.0))
                Spacer()
                
            }
            HStack(spacing: 14.0) {
                TextField(LocalizedText.enter_your_organization_identification_number.localized(), text: $viewModel.organizationDocNumber, onEditingChanged: { (editingChanged) in
                    
                })
                .font(MeiFontMontserrat.medium(size: 13.0))
                .keyboardType(.alphabet)
                .focused($isOrganizationDocNumberFocused)
            }
            .padding(.horizontal, 14.0)
            .frame(height: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                    .padding(.all, 1)
            )
            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
            .onTapGesture { isOrganizationDocNumberFocused = true; scrollViewProxy?.scrollTo(Field.organizationDocNumberField) }
            .opacity(viewModel.userIntrectionOrgDocNo ? 1.0 : 0.5)
        }
        .padding(0)
        .id(Field.organizationDocNumberField)
    }
    
    private var organizationDocumentTextField: some View {   //OrganizationDocument Textfield
        VStack(spacing: 6.0) {
            HStack {
                Image(.iconOrganization)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 16.0, height: 16.0)
                Text(LocalizedText.organization_document.localized().uppercased())
                    .font(MeiFontMontserrat.bold(size: 14.0))
                Spacer()
            }
//            VStack{
                HStack(spacing: 10.0) {
                    HStack(spacing: 14.0) {
                        if viewModel.selectedOrganizationDocument != nil || viewModel.selectedOrganizationDocumentURL != nil {
                            Text(viewModel.organizationDocument)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .lineLimit(1)
                        } else {
                            Text(LocalizedText.upload_photo___.localized())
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
                    .onTapGesture { isOrganizationDocumentFocused = true; scrollViewProxy?.scrollTo(Field.organizationDocumentField); showOrgannizationImagePicker.toggle(); hideKeyboard() }
                    .sheet(isPresented: $showOrgannizationImagePicker) {
                        //                CustomCropPickerView(selectedImage: $viewModel.selectedOrganizationDocument)
                        
                        FixImageCropPicker(image: $viewModel.selectedOrganizationDocument, cropSize: CGSize(width: 300, height: 300)) { croppedImage in
                            if let croppedImage = croppedImage {
                                self.viewModel.selectedOrganizationDocument = croppedImage
                                self.viewModel.organizationDocument = croppedImage.description
                            }
                        }.id(viewModel.selectedOrganizationDocument)
                    }
//                    if viewModel.selectedOrganizationDocument != nil || viewModel.selectedOrganizationDocumentURL != nil {
//                        Button {
//                            actionRemoveOrganizationDocumentButton()
//                        } label: {
//                            Image("icon_close2")
//                                .frame(width: 44, height: 44)
//                                .aspectRatio(contentMode: .fit)
//                        }
//                        .frame(width: 44,height: 44)
//                        .background(LinearGradient.buttonGradient)
//                        .clipShape(RoundedRectangle(cornerRadius: 7.0))
//                    }
                }
                .opacity(viewModel.userIntrectionOrgDoc ? 1.0 : 0.5)
//                if viewModel.selectedOrganizationDocument != nil || viewModel.selectedOrganizationDocumentURL != nil {
//                    HStack {
//                        Spacer()
//                        Button {
//                            actionRemoveOrganizationDocumentButton()
//                        } label: {
//                            ZStack {
//                                Image("delete")
//                                    .tint(.white)
//                                    .frame(width: 32, height: 32)
//                                    .aspectRatio(contentMode: .fit)
//                            }
//                            .frame(width: 22,height: 22)
//                        }
//                    }
//                }
//            }
        }
        .padding(0)
        .id(Field.organizationDocumentField)
    }
    
    var managedExternallyMessage: some View {
        HStack {
            Image(.iconInfo2)
                .resizable()
                .renderingMode(.template)
                .foregroundColor(MeiColor.black)
                .aspectRatio(contentMode: .fit)
                .frame(width: 11, height: 11)
                .overlay(AbsolutePositionReader("deliveryInfo"))
                .offset(x:5)
            Text(LocalizedText.your_organization_is_managed_externally_and_cannot_be_modified_in_the_app.localized())
                        .font(MeiFontMontserrat.medium(size: 8))
                        .foregroundColor(MeiColor.gray)
            Spacer()
        }
    }
    
    var supplierDocumentStatus: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(.iconInfo2)
                .renderingMode(.template)
                .aspectRatio(contentMode: .fit)
                .frame(width: 20,height: 20)
                .tint(MeiColor.black)
            Text(viewModel.getDocumentStatus())
                .font(MeiFontMontserrat.semiBold(size: 13.0))
                .foregroundColor(MeiColor.black)
                .padding(.horizontal,2)
            Spacer()
        }
        .padding(EdgeInsets(top: 20, leading: 20, bottom: 0, trailing: 20))
    }
    
    var supplierNextBottomButton: some View {
            Button {
                if isPersonalInfoFlow {
                    actionSaveButton()
                } else if isBuyServiceFlow {
                    actionSaveButton()
                } else {
                    actionNextButton()
                }
            } label: {
                Text(isPersonalInfoFlow ? LocalizedText.save.localized().uppercased() : LocalizedText.next.localized().uppercased())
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
                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())){
                    if isPersonalInfoFlow && isSave {
//                        if appRootManager.currentRoot == .dashboard {
//                            appRootManager.currentRoot = .showDashboard
//                        } else {
//                            appRootManager.currentRoot = .dashboard
//                        }
                        NotificationCenter.default.post(name: Notification.Name.taskBackAccountScreen, object: true)
                    } else if isBuyServiceFlow && isSave {
//                        dismiss()
//                        withAnimation(.none) {
//                           dismiss()
//                        }
                        NotificationCenter.default.post(name: Notification.Name.taskBackToBuyProcess, object: true)
                    } else if isNext {
                        
                        if isSave == false && isNext == true {
                            self.hasDirectAccess = self.viewModel.hasDirectAccess
                            
//                            if (viewModel.organizationDocNumber ?? "").isEmpty && (viewModel.organization ?? "").isEmpty {
//                                self.hasDirectAccess = false
//                            } else {
//                                self.hasDirectAccess = true
//                            }
                            self.isActiveSupplierPortfolioView = true
                        }
                    }
                })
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
                if status {
                    isSave = false
                    isNext = true
                } else {
                    isSave = false
                    isNext = false
                }
                showingAlert = status
//                if status {
//                    self.isActiveSupplierPortfolioView = trueoga
//                }
            }
        } else {
            isSave = false
            isNext = false
            showingAlert = true
        }
    }
    
    func actionSaveButton() {
        debugPrint("supplier add business information: action save button")
        hideKeyboard()
        if viewModel.validate() {
            viewModel.callSupplierAddInformationApi { status in
                if status {
                    isSave = true
                    isNext = false
                } else {
                    isSave = false
                    isNext = false
                }
                showingAlert = true
            }
        } else {
            isSave = false
            isNext = false
            showingAlert = true
        }
    }
    
    func actionRemoveOrganizationDocumentButton() {
        debugPrint("supplier add business information: action remove organization document")
        viewModel.selectedOrganizationDocument = nil
        viewModel.organizationDocument = ""
        viewModel.selectedOrganizationDocumentURL = nil
    }
    
    func actionRemoveOrganizationButton() {
        debugPrint("supplier add business information: action remove organization")
        viewModel.organizationIndex = nil
        viewModel.organization = nil
    }
    
}

#Preview {
    SupplierAddBusinessInformationView()
}
