//
//  LoginView.swift
//  MEI
//
//  Created by Visions  IOS on 08/07/24.
//

import SwiftUI

struct LoginView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject var viewModel = LoginViewModel()
    @State private var isSecurePasswordEntry = true
    @State var isActiveSignupView: Bool = false
    @State private var isActiveForgotPasswordView: Bool = false
//    @State private var isActiveDashboardView: Bool = false
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @State private var showingAlert = false
    @FocusState var isEmailFocused:Bool
    @FocusState var isPasswordFocused:Bool
    @State var isComingFrom: ViewIdentifier?
    @State private var alertMessage: String?
    @State private var scrollViewProxy: ScrollViewProxy?
    
    //MARK: View
    var body: some View {
        //ContentView
        if #available(iOS 16.0, *) {
//            NavigationStack {
            mainView
                    .navigationDestination(isPresented: $isActiveSignupView) {
                        SignupView(isComingFrom: .LoginView)
                    }.navigationDestination(isPresented: $isActiveForgotPasswordView) {
                        ForgotPasswordView()
                    }
//                    .navigationDestination(isPresented: $isActiveDashboardView) {
//                        DashboardView()
//                    }
//            }
        } else {
//            NavigationView {
                NavigationLink(destination: SignupView(isComingFrom: .LoginView), isActive: $isActiveSignupView){
                    EmptyView()
                }
                NavigationLink(destination: ForgotPasswordView(), isActive: $isActiveForgotPasswordView){
                    EmptyView()
                }
//                NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView){
//                    EmptyView()
//                }
            mainView
//            }
        }

    }
    
    var mainView: some View {
        ZStack{
            GeometryReader{ gr_main in
                ScrollViewReader { reader in
                    ScrollView {
                        VStack(spacing: 0, content: {
                            //TopView : skip button view
                            HStack(content: {
                                Spacer()
                                Text(LocalizedText.skip.localized())
//                                Text("Skip".localized())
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
                            //LoginView : title and subtitle
                            Text(LocalizedText.login.localized())
//                            Text("Login".localized())
                                .font(MeiFontMontserrat.extraBold(size: 22))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30.0)
                            Spacer().frame(height: 6.0)
                            TitleUnderlineView()
                            Spacer().frame(height: 15.0)
                            Text(LocalizedText.loginExistingAccount.localized())
//                            Text("Login to your existing account".localized())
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
                                Spacer()
                                    .frame(height: 8.0)
                                //forgot password button
                                HStack {
                                    Spacer()
                                    Button {
                                        actionForgotPasswordButton()
                                    } label: {
                                        Text(LocalizedText.forgotPassword_.localized())
//                                        Text("Forgot Password?".localized())
                                            .font(MeiFontMontserrat.medium(size: 13.0))
                                            .foregroundColor(MeiColor.red)
                                    }
                                }
                                .padding(.horizontal, 20)
                                Spacer()
                                    .frame(minHeight: 100.0)
                            }
                            //                    .frame(height: centerProxy.size.height)
                            //
                            //                })
                            VStack(spacing: 18.0) {
                                HStack(spacing: 0) {
                                    Text(self.viewModel.signupAttributtedString)
                                        .onTapGesture {
                                            actionSignup()
                                        }
                                }
                                Button {
                                    actionLoginButton()
                                } label: {
                                    Text(LocalizedText.login.localized().uppercased())
//                                    Text("Login".localized().uppercased())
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
                                    Alert(title:
                                            Text(LocalizedText.alert.localized().capitalized),
//                                          Text("alert".localized().capitalized),
                                          message: Text(alertMessage ?? ""),
                                          dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                                        
                                    })
                                }
                            }
                            .padding(20.0)
                        })
                        .navigationBarHidden(true)
                        .frame(minHeight: gr_main.size.height)
                        .onAppear {
                            self.enableLightStatusBar(viewName: .LoginView)
                        }
                    }
                    .onAppear{
                        scrollViewProxy = reader
                        if AppData.shared.unAuthorizedUser {
                            alertMessage = LocalizedText.session_expired_please_login.localized()
                            showingAlert = true
                        }
                    }
                }
            }
            if viewModel.isLoading {
                SpinnerView()
            }
                
        }
    }
    
    //MARK: Function
    func validate() -> Bool {
        var isValid: Bool = false
        if viewModel.email.isEmpty {
//            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_enter_your_email_address.localized()
//            alertMessage = "Please enter your email address".localized()
        } else if (viewModel.email.isValid(regexes: ["^[A-Z0-9a-z\\._%+-]+@([A-Za-z0-9-]+\\.)+[A-Za-z]{2,49}$"]) == false) {
//            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_check_your_email_address.localized()
//            alertMessage = "Please check your email address".localized()
        } else if viewModel.password.isEmpty {
//            focusedField = .passwordField
            alertMessage = LocalizedAlertText.please_enter_your_password.localized()
//            alertMessage = "Please enter your password".localized()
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
//        debugPrint("action skip")
//        if (isComingFrom == .HomeView || isComingFrom == .ChatListView) {
//            self.dismiss()
//        } else {
//            self.isActiveDashboardView = true
//        }
        DispatchQueue.main.async {
            viewModel.email = ""
            viewModel.password = ""
            appRootManager.currentRoot = .dashboard
        }
    }
    //this function called when signup button onTapGesture call
    func actionSignup() {
        //navigate to Signup screen
        debugPrint("action Signup")
        isActiveSignupView = true
    }
    //this function called when login button on tapped.
    func actionLoginButton() {
        //navigate to Main screen
        debugPrint("action login button")
        if (validate() == true) {
            viewModel.callLoginApi { status in
                DispatchQueue.main.async {
                    if status {
    //                    isActiveDashboardView = true
                        DispatchQueue.main.async {
                            viewModel.email = ""
                            viewModel.password = ""
                            if appRootManager.currentRoot == .dashboard {
                                appRootManager.currentRoot = .showDashboard
                            } else {
                                appRootManager.currentRoot = .dashboard
                            }
                        }
                    } else {
                        alertMessage = viewModel.errorMessage ?? ""
                        showingAlert = true
                    }
                }
            }
        }
        else {
            showingAlert = true
        }
    }
    //this function called when forgot password button on tapped.
    func actionForgotPasswordButton() {
        //navigate to Forgot password screen
        print("actionForgotPasswordButton")
        self.isActiveForgotPasswordView = true
    }
    
}

#Preview {
    LoginView()
}
