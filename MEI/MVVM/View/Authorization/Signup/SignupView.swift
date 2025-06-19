//
//  SignupView.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import SwiftUI


struct SignupView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var viewModel = SignupViewModel()
    @State private var isSecurePasswordEntry = true
//    @State private var isActiveLoginView: Bool = false
//    @State private var isActiveDashboardView: Bool = false
//    @State private var isActivePersonalDetailView: Bool = false
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @State var isComingFrom: ViewIdentifier?
    @State private var showingAlert = false
    @State private var isReferalCodePopUpView = false
    @State private var isSuccess = false
    @State private var alertMessage: String?
    @State private var scrollViewProxy: ScrollViewProxy?
    
//    @FocusState var isEmailFocused:Bool
//    @FocusState var isPasswordFocused:Bool
    
    
    //MARK: View
    var body: some View {
        //ContentView
        ZStack {
//            if #available(iOS 16.0, *) {
//                VStack{
//                    
//                }
//                .navigationDestination(isPresented: $isActivePersonalDetailView) {
//                    PersonalDetailView()
//                }
//                .navigationDestination(isPresented: $isActiveDashboardView) {
//                    DashboardView()
//                }
//            } else {
//                NavigationLink(destination: PersonalDetailView(), isActive: $isActivePersonalDetailView){
//                    EmptyView()
//                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView){
//                    EmptyView()
//                }
//            }
            GeometryReader{ gr_main in
                ScrollViewReader { reader in
                    ScrollView {
                        VStack(spacing: 0, content: {
                            //TopView : skip button view
                            HStack(content: {
                                Spacer()
                                Text(LocalizedText.skip.localized())
                                    .font(MeiFontMontserrat.medium(size: 16.0))
                                Image(.iconSkip)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 21, height: 21)
                            })
                            .onTapGesture {
                                actionSkip()
                            }
                            .padding(20)
                            Spacer()
                                .frame(height: 66.0)
                            //SignupView : title and subtitle
                            Text(LocalizedText.sign_up.localized())
                                .font(MeiFontMontserrat.extraBold(size: 22))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30.0)
                            Spacer().frame(height: 6.0)
                            TitleUnderlineView()
                            Spacer().frame(height: 15.0)
                            Text(LocalizedText.create_a_new_account.localized())
                                .font(MeiFontMontserrat.medium(size: 15.0))
                                .foregroundColor(MeiColor.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30.0)
                            //input fields : email and password
                            //                GeometryReader(content: { centerProxy in
                            VStack {
                                Spacer()
                                    .frame(height: 120.0)
                                VStack(spacing: 29.0) {
                                    //Email Textfield
                                    VStack(spacing: 6.0) {
                                        HStack {
                                            Image(.iconEmail)
                                                .resizable()
                                                .aspectRatio(contentMode: .fit)
                                                .frame(width: 14.3, height: 11)
                                            Text(LocalizedText.email.localized().uppercased())
                                                .font(MeiFontMontserrat.bold(size: 14.0))
                                            Spacer()
                                        }
                                        HStack(spacing: 14.0) {
                                            TextField(LocalizedText.enterEmailAddress___.localized(), text: $viewModel.email, onEditingChanged: { (editingChanged) in
                                                
                                            })
                                            .textContentType(.emailAddress)
                                            .font(MeiFontMontserrat.medium(size: 13.0))
                                            .keyboardType(.emailAddress)
                                            .focused($focusedField, equals: .emailField)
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
                                    .id(Field.emailField)
                                    .onTapGesture { focusedField = .emailField; scrollViewProxy?.scrollTo(Field.emailField)}
                                    
                                    //Password Textfield
                                    VStack(spacing: 6.0) {
                                        HStack {
                                            Image(.iconPassword)
                                                .resizable()
                                                .aspectRatio(contentMode: .fit)
                                                .frame(width: 13, height: 14)
                                            Text(LocalizedText.password.localized().uppercased())
                                                .font(MeiFontMontserrat.bold(size: 14.0))
                                            Spacer()
                                        }
                                        HStack(spacing: 14.0) {
                                            if (isSecurePasswordEntry == true) {
                                                SecureField(LocalizedText.enter_password___.localized(), text: $viewModel.password, onCommit: {
                                                    
                                                })
                                                .font(MeiFontMontserrat.medium(size: 13.0))
                                                .keyboardType(.asciiCapable)
                                                .focused($focusedField, equals: .passwordField)
                                            } else {
                                                TextField(LocalizedText.enter_password___.localized(), text: $viewModel.password, onEditingChanged: { (editingChanged) in
                                                    
                                                })
                                                .font(MeiFontMontserrat.medium(size: 13.0))
                                                .keyboardType(.asciiCapable)
                                                .focused($focusedField, equals: .passwordField)
                                            }
                                            
                                            Button(action: {
                                                print("Show password toggle button")
                                                self.isSecurePasswordEntry.toggle()
                                            }) {
                                                
                                                Image(self.isSecurePasswordEntry ? .iconShowpassword : .iconHidepassword)
                                                //                                                        .renderingMode(.template)
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                //                                                        .foregroundColor(color)
                                                    .frame(width: 19.0, height: 19.0)
                                                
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
                                    .id(Field.passwordField)
                                    .onTapGesture { focusedField = .passwordField; scrollViewProxy?.scrollTo(Field.passwordField)}
                                }
                                .padding(.horizontal,20.0)
                                //referal code
                                if viewModel.referralCode.isEmpty {
                                    HStack(spacing: 2.0) {
                                        Spacer()
                                        Text(LocalizedText.have_a_referral_code.localized())
                                            .font(MeiFontMontserrat.medium(size: 13.0))
                                            .foregroundColor(MeiColor.black)
                                        Button {
                                            self.isReferalCodePopUpView.toggle()
                                        } label: {
                                            Text(viewModel.useCodeAttributedString)
                                                .font(MeiFontMontserrat.semiBold(size: 13.0))
                                                .foregroundColor(MeiColor.black)
                                        }
                                    }
                                    .padding(.horizontal, 20)
                                } else {
                                    HStack(spacing: 2.0) {
                                        Image("code_applied")
                                        Text(LocalizedText.referral_code_is_applied.localized())
                                            .font(MeiFontMontserrat.medium(size: 13.0))
                                            .foregroundColor(MeiColor.lightGreen)
                                        Spacer()
                                        Button {
                                            actionRemoveCodeButton()
                                        } label: {
                                            Text(viewModel.removeCodeAttributedString)
                                                .font(MeiFontMontserrat.semiBold(size: 13.0))
                                                .foregroundColor(MeiColor.red)
                                        }
                                    }
                                    .padding(.horizontal, 20)
                                }
                                Spacer()
                                    .frame(minHeight: 100.0)
                            }
                            //                    .frame(height: centerProxy.size.height)
                            //
                            //                })
                            VStack(spacing: 18.0) {
                                HStack(spacing: 5.0) {                                Text(self.viewModel.signupAttributtedString)
                                        .onTapGesture {
                                            actionLogin()
                                        }
                                }
                                Button {
                                    actionSignupButton()
                                } label: {
                                    Text(LocalizedText.sign_up.localized().uppercased())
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
                                    Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                                        if isSuccess {
                                            //                                        isActivePersonalDetailView = true
                                            self.dismiss()
                                            isSuccess = false
                                        }
                                    })
                                }
                            }
                            .padding(20.0)
                        })
                        .navigationBarHidden(true)
                        .frame(minHeight: gr_main.size.height)
                    }
                    .onAppear{
                        scrollViewProxy = reader
                    }
                }
            }
            if viewModel.isLoading {
                SpinnerView()
            } else if isReferalCodePopUpView {
                ReferalCodePopUpView(referalCode: $viewModel.referralCode) { code in
                    isReferalCodePopUpView = false
                    if viewModel.referralCode.isEmpty {
                        alertMessage = LocalizedText.pleaseEnterReferralCode.localized()
                        self.showingAlert = true
                    }
                } actionCancel: {
                    isReferalCodePopUpView = false
                }

            }
        }
        
    }
    //MARK: Function
    func validate() -> Bool {
        var isValid: Bool = false
        if viewModel.email.isEmpty {
//            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_enter_your_email_address.localized()
        } else if (viewModel.email.isValid(regexes: ["^[A-Z0-9a-z\\._%+-]+@([A-Za-z0-9-]+\\.)+[A-Za-z]{2,49}$"]) == false) {
//            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_check_your_email_address.localized()
        } else if viewModel.password.isEmpty {
//            focusedField = .passwordField
            alertMessage = LocalizedAlertText.please_enter_your_password.localized()
//        } else if (viewModel.password.isValid(regexes: ["^[a-zA-Z0-9]{8,}"]) == false) {
        } else if (viewModel.password.count <= 7) {
//            focusedField = .passwordField
            alertMessage = LocalizedAlertText.password_validation.localized()
        } else {
            isValid = true
        }
        return isValid
    }
    
    //MARK: Action
    
    //this function called when skip button onTapGesture call
    func actionSkip() {
        //navigate to Main screen
        debugPrint("action skip")
//        self.isActiveDashboardView = true
        viewModel.email = ""
        viewModel.password = ""
        appRootManager.currentRoot = .dashboard
    }
    //this function called when login button onTapGesture call.
    func actionLogin() {
        //navigate to login screen
        debugPrint("action login")
        self.dismiss()
//        if (isComingFrom == .LoginView) {
//            self.dismiss()
//        } else {
//            isActiveLoginView = true
//        }
    }
    //this function called when signup button on tapped.
    func actionSignupButton() {
        //navigate to Home screen
        debugPrint("action signup button")
        if (validate() == true) {
            viewModel.callSignupApi { status, msg  in
                if status {
                    viewModel.email = ""
                    viewModel.password = ""
                }
                isSuccess = status
                alertMessage = msg
                self.showingAlert = true
            }
        } else {
            self.showingAlert = true
        }
    }
    
    //this function called when remove code text button on tapped.
    func actionRemoveCodeButton() {
        self.viewModel.referralCode = ""
    }
    
}

#Preview {
    SignupView()
}
