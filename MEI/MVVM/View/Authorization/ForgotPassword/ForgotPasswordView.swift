//
//  ForgotPasswordView.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import SwiftUI

struct ForgotPasswordView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel = SignupViewModel()
    @FocusState private var focusedField: Field?
    @FocusState private var focusedView: FocusedView?
    @State private var showingAlert = false
    @State private var alertMessage: String?
    
    @FocusState var isEmailFocused:Bool
    
    //MARK: View
    var body: some View {
        //ContentView
        ZStack {
            GeometryReader{ gr_main in
                ScrollView {
                    VStack(spacing: 0, content: {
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
                        Spacer()
                            .frame(height: 66.0)
                        //SignupView : title and subtitle
                        Text(LocalizedText.forgotPassword.localized())
                            .font(MeiFontMontserrat.extraBold(size: 22))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30.0)
                        Spacer().frame(height: 6.0)
                        TitleUnderlineView()
                        Spacer().frame(height: 15.0)
                        Text(LocalizedText.we_will_send_instructions_to_reset_password_on_your_email_address.localized())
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
                            }
                            .padding(.horizontal,20.0)
                            Spacer()
                                .frame(minHeight: 100.0)
                        }
                        //                    .frame(height: centerProxy.size.height)
                        //
                        //                })
                        VStack(spacing: 0.0) {
                            Button {
                                actionForgotPasswordButton()
                            } label: {
                                Text(LocalizedText.forgotPassword.localized().uppercased())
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
        } else {
            isValid = true
        }
        return isValid
    }
    
    //MARK: Action
    
    //this function called when skip button onTapGesture call
    func actionBack() {
        //back to previous view
        debugPrint("action back")
        self.dismiss()
    }
    //this function called when forgot password button on tapped.
    func actionForgotPasswordButton() {
        //navigate to Forgot password screen
        debugPrint("action forgot password button")
        if (validate() == true) {
           //call forgot password api
        } else {
            self.showingAlert = true
        }
    }
    
}

#Preview {
    ForgotPasswordView()
}
