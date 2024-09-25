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
    @ObservedObject var viewModel = LoginViewModel()
    @State private var isSecurePasswordEntry = true
    @State var isActiveSignupView: Bool = false
    @State private var isActiveForgotPasswordView: Bool = false
    @State private var isActiveDashboardView: Bool = false
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @State private var showingAlert = false
    @FocusState var isEmailFocused:Bool
    @FocusState var isPasswordFocused:Bool
    @State var isComingFrom: ViewIdentifier?
    @State private var alertMessage: String?
    
    
    //MARK: View
    var body: some View {
        //ContentView
        
        ZStack {
            if #available(iOS 16.0, *) {
                VStack{
                    
                }.navigationDestination(isPresented: $isActiveSignupView) {
                    SignupView(isComingFrom: .LoginView)
                }.navigationDestination(isPresented: $isActiveForgotPasswordView) {
                    ForgotPasswordView()
                }.navigationDestination(isPresented: $isActiveDashboardView) {
                    DashboardView()
                }
            } else {
                NavigationLink(destination: SignupView(isComingFrom: .LoginView), isActive: $isActiveSignupView){
                    EmptyView()
                }
                NavigationLink(destination: ForgotPasswordView(), isActive: $isActiveForgotPasswordView){
                    EmptyView()
                }
                NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView){
                    EmptyView()
                }
            }
          
            GeometryReader{ gr_main in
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
                        //LoginView : title and subtitle
                        Text(LocalizedText.login.localized())
                            .font(MeiFontMontserrat.extraBold(size: 22))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30.0)
                        Spacer().frame(height: 6.0)
                        TitleUnderlineView()
                        Spacer().frame(height: 15.0)
                        Text(LocalizedText.loginExistingAccount.localized())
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
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconEmail),
                                    frameTitleIcon: CGSize(width: 14.3, height: 11),
                                    title: LocalizedText.email.localized().uppercased(),
                                    text: $viewModel.email,
                                    placeholder: LocalizedText.enterEmailAddress___.localized(), focusedField: isEmailFocused
                                )
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconPassword),
                                    frameTitleIcon: CGSize(width: 13, height: 14),
                                    title: LocalizedText.password.localized().uppercased(),
                                    text: $viewModel.password,
                                    placeholder: LocalizedText.enter_password___.localized(),
                                    rightButtonIcon: Image(self.isSecurePasswordEntry ? .iconShowpassword : .iconHidepassword),
                                    frameRightButtonIcon: CGSize(width: 19, height:19),
                                    isSecureTextEntry: isSecurePasswordEntry,
                                    onRightButtonTap: {
                                        print("Show password toggle button")
                                        self.isSecurePasswordEntry.toggle()
                                    }, focusedField: isPasswordFocused
                                )
//                                .accessibilityFocused()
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
                                        isActiveSignupView = true
                                        actionSignup()
                                    }
                            }
                            Button {
                                actionLoginButton()
                            } label: {
                                Text(LocalizedText.login.localized().uppercased())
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
                                        Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())))
                                    }
                        }
                        .padding(20.0)
                    })
                    .navigationBarHidden(true)
                    .frame(minHeight: gr_main.size.height)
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
            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_enter_your_email_address.localized()
        } else if (viewModel.email.isValid(regexes: ["^[A-Z0-9a-z\\._%+-]+@([A-Za-z0-9-]+\\.)+[A-Za-z]{2,49}$"]) == false) {
            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_check_your_email_address.localized()
        } else if viewModel.password.isEmpty {
            focusedField = .passwordField
            alertMessage = LocalizedAlertText.please_enter_your_password.localized()
//        } else if (viewModel.password.isValid(regexes: ["^[a-zA-Z0-9]{8,}"]) == false) {
//            focusedField = .passwordField
//            alertMessage = LocalizedAlertText.password_validation.localized()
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
            self.isActiveDashboardView = true
//        }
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
                if status == true {
                    isActiveDashboardView = true
                } else {
                    alertMessage = viewModel.errorMessage ?? ""
                    showingAlert = true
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
        self.isActiveForgotPasswordView = true
    }
    
}

#Preview {
    LoginView()
}
