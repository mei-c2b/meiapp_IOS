//
//  ISVerifiedView.swift
//  MEI
//
//  Created by ios6 on 16/09/25.
//

import SwiftUI

struct VerifyStatusView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appRootManager: AppRootManager
    @State var msg = ""
    @State var isVerify = false
   // @StateObject private var viewModel = IDVerificationViewModel()
    var body: some View {
        VStack(){
            if isVerify {
                verificationSuccess
            }else {
                verificationFailed
            }
        }
        .navigationBarHidden(true)
    }
    
    var settingsHeader: some View {
        HStack(spacing:0.0) {
            Button {
                self.dismiss()
                dismiss()
            } label: {
                Image(.iconBack)
                    .frame(width: 20,height: 20)
            }
            Spacer()
            Text(LocalizedText.regula_verification.localized())
                .font(MeiFontMontserrat.bold(size: 15))
                .foregroundColor(MeiColor.black)
                .padding(.leading, 20)
                .padding(.trailing,40)
            Spacer()
        }.padding(.bottom,23)
        
    }
    
    var verificationSuccess: some View {
        ZStack {
            VStack(spacing: 20.0) {
                HStack {
                    Button {
                        debugPrint("action back")
                      //  regulaResetVerificationFullProcess()
                        // viewModel.showSettingView = true
                        if appRootManager.currentRoot == .showDashboard {
                            appRootManager.currentRoot = .dashboard
                        } else {
                            appRootManager.currentRoot = .showDashboard
                        }
                       // dismiss()
                    } label: {
                        Image(.iconBack)
                            .renderingMode(.template)
                            .tint(MeiColor.black)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 8, height: 13)
                            .padding(.vertical, 9.5)
                            .padding(.leading, 3.0)
                            .padding(.trailing, 13.0)
                    }
                    .frame(width: 20, height: 20)
                    Spacer()
                    Text(LocalizedText.regula_verification.localized())
                        .font(MeiFontMontserrat.bold(size: 15.0))
                        .frame(alignment: .center)
                        .multilineTextAlignment(.center)
                        .padding(.trailing, 20.0)
                    Spacer()
                }
                Spacer()
                VStack{
                    Image(systemName: "checkmark.circle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .foregroundColor(MeiColor.green)
                        .frame(width: 94.0, height: 94.0)
                    Text(msg)
                        .font(MeiFontMontserrat.bold(size: 16.0))
                        .multilineTextAlignment(.center)
                        .padding()
                        .padding(.top,60.0)
                }.padding(.bottom,(UIScreen.main.bounds.height*30)/100)
                Spacer()
                Button {
                    debugPrint("back to home")
//                    viewModel.showSettingView = true
                    if appRootManager.currentRoot == .showDashboard {
                        appRootManager.currentRoot = .dashboard
                    } else {
                        appRootManager.currentRoot = .showDashboard
                    }
                  //  regulaResetVerificationFullProcess()
                   //  dismiss()
                } label: {
                    Text(LocalizedText.ok.localized())
                        .font(MeiFontMontserrat.extraBold(size: 16.0))
                        .foregroundColor(MeiColor.white)
                        .frame(maxWidth: .infinity)
                        .contentShape(Rectangle())
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(LinearGradient.buttonGradient)
                .clipShape(RoundedRectangle(cornerRadius: 7.0))
            }
            .padding()
            .task {
              
            }
//            if viewModel.isLoading {
//                SpinnerView()
//            }
        }
    }

    var verificationFailed: some View {
        ZStack {
            VStack(spacing: 20.0) {
                HStack {
                    Button {
                        debugPrint("action back")
                      //  viewModel.showSettingView = true
                       // regulaResetVerificationFullProcess()
                        if appRootManager.currentRoot == .showDashboard {
                            appRootManager.currentRoot = .dashboard
                        } else {
                            appRootManager.currentRoot = .showDashboard
                        }
                        dismiss()
                    } label: {
                        Image(.iconBack)
                            .renderingMode(.template)
                            .tint(MeiColor.black)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 8, height: 13)
                            .padding(.vertical, 9.5)
                            .padding(.leading, 3.0)
                            .padding(.trailing, 13.0)
                    }
                    .frame(width: 20, height: 20)
                    Spacer()
                    Text(LocalizedText.regula_verification.localized().uppercased())
                        .font(MeiFontMontserrat.bold(size: 15.0))
                        .frame(alignment: .center)
                        .multilineTextAlignment(.center)
                        .padding(.trailing, 20.0)
                    Spacer()
                }
                Spacer()
                VStack{
                    Image(systemName: "xmark.circle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .foregroundColor(MeiColor.mediumRed)
                        .frame(width: 94.0, height: 94.0)
                    Text(msg)
                        .font(MeiFontMontserrat.bold(size: 16.0))
                        .multilineTextAlignment(.center)
                        .padding()
                        .padding(.top,60.0)
                }.padding(.bottom,(UIScreen.main.bounds.height*30)/100)
                Spacer()
                Button {
                    debugPrint("try again")
//                    viewModel.showSettingView = true
//                   dismiss()
                    if appRootManager.currentRoot == .showDashboard {
                        appRootManager.currentRoot = .dashboard
                    } else {
                        appRootManager.currentRoot = .showDashboard
                    }
                    
                   // self.regulaTryAgainVerificationFullProcess()
                } label: {
                    Text(LocalizedText.regula_try_again.localized().uppercased())
                        .font(MeiFontMontserrat.extraBold(size: 16.0))
                        .foregroundColor(MeiColor.white)
                        .frame(maxWidth: .infinity)
                        .contentShape(Rectangle())
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(LinearGradient.buttonGradient)
                .clipShape(RoundedRectangle(cornerRadius: 7.0))
            }
            .padding()
            .task {
            }
//            if viewModel.isLoading {
//                SpinnerView()
//            }
        }
    }

    
}

#Preview {
    VerifyStatusView()
}
