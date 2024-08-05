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
    @State private var isActiveSignupView: Bool = false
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
        NavigationLink(destination: SignupView(isComingFrom: .LoginView), isActive: $isActiveSignupView){
            EmptyView()
        }
        NavigationLink(destination: ForgotPasswordView(), isActive: $isActiveForgotPasswordView){
            EmptyView()
        }
        NavigationLink(destination: DashboardView(), isActive: $isActiveDashboardView){
            EmptyView()
        }
        //ContentView
        ZStack {
            GeometryReader{ gr_main in
                ScrollView {
                    VStack(spacing: 0, content: {
                        //TopView : skip button view
                        HStack(content: {
                            Spacer()
                            Text(LocalizedText.skip)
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
                        Text(LocalizedText.login)
                            .font(MeiFontMontserrat.extraBold(size: 22))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30.0)
                        Spacer().frame(height: 6.0)
                        TitleUnderlineView()
                        Spacer().frame(height: 15.0)
                        Text(LocalizedText.loginExistingAccount)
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
                                    title: LocalizedText.email.uppercased(),
                                    text: $viewModel.email,
                                    placeholder: LocalizedText.enterEmailAddress___, focusedField: isEmailFocused
                                )
                                TextFieldWithIconButtons(
                                    titleIcon: Image(.iconPassword),
                                    frameTitleIcon: CGSize(width: 13, height: 14),
                                    title: LocalizedText.password.uppercased(),
                                    text: $viewModel.password,
                                    placeholder: LocalizedText.enterPassword,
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
                                    Text(LocalizedText.forgotPassword+"?")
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
                            
                            //don't have an account button
                            //                    //Method one
                            //                    Text(self.dontHaveAccountAttributedString)
                            ////                        .font(MeiFontMontserrat.medium(size: 13.0))
                            //                        .foregroundColor(MeiColor.black)
                            //                        .gesture(
                            //                            TapGesture()
                            //                                .onEnded({ value in
                            //                                })
                            //                        )
                            //Method two
                            HStack(spacing: 5.0) {
                                Text(LocalizedText.don_not_have_an_account)
                                    .font(MeiFontMontserrat.medium(size: 13.0))
                                    .foregroundColor(MeiColor.black)
                                Text(self.viewModel.signupAttributtedString)
                                    .onTapGesture {
                                        actionSignup()
                                    }
                                Text(LocalizedText.now + ".")
                                    .font(MeiFontMontserrat.medium(size: 13.0))
                                    .foregroundColor(MeiColor.black)
                            }
                            
                            Button {
                                actionLoginButton()
                            } label: {
                                Text(LocalizedText.login.uppercased())
                                    .font(MeiFontMontserrat.extraBold(size: 16.0))
                                    .foregroundColor(MeiColor.white)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(LinearGradient.buttonGradient)
                            .clipShape(RoundedRectangle(cornerRadius: 7.0))
                            .alert(isPresented: $showingAlert) {
                                        Alert(title: Text(LocalizedText.alert.capitalized), message: Text(alertMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.uppercased())))
                                    }
                        }
                        .padding(20.0)
                    })
                    .navigationBarHidden(true)
                    .frame(minHeight: gr_main.size.height)
                }
            }
        }
        
    }
    
    //MARK: Function
    func validate() -> Bool {
        var isValid: Bool = false
        if viewModel.email.isEmpty {
            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_enter_your_email_address
        } else if (viewModel.email.isValid(regexes: ["^[A-Z0-9a-z\\._%+-]+@([A-Za-z0-9-]+\\.)+[A-Za-z]{2,49}$"]) == false) {
            focusedField = .emailField
            alertMessage = LocalizedAlertText.please_check_your_email_address
        } else if viewModel.password.isEmpty {
            focusedField = .passwordField
            alertMessage = LocalizedAlertText.please_enter_your_password
        } else if (viewModel.password.isValid(regexes: ["^[a-zA-Z0-9]{8,}"]) == false) {
            focusedField = .passwordField
            alertMessage = LocalizedAlertText.password_validation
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
        if (isComingFrom == .HomeView || isComingFrom == .ChatListView) {
            self.dismiss()
        } else {
            self.isActiveDashboardView = true
        }
    }
    //this function called when signup button onTapGesture call
    func actionSignup() {
        //navigate to Signup screen
        debugPrint("action Signup")
        self.isActiveSignupView = true
    }
    //this function called when login button on tapped.
    func actionLoginButton() {
        //navigate to Main screen
        debugPrint("action login button")
        if (validate() == true) {
            viewModel.callLoginApi { status in
                if status == true {
                    self.isActiveDashboardView = true
                }
            }
        } else {
            self.showingAlert = true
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
