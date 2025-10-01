//
//  StepForVerification.swift
//  MEI
//
//  Created by ios6 on 16/09/25.
//

import SwiftUI


struct StepForVerification: View {
    @Environment(\.dismiss) var dismiss
    @State private var isIDVerification: Bool = false
    @StateObject private var viewModel = IDVerificationViewModel()
    var body: some View {
        VStack(){
            verificationInstruction
        }.navigationBarHidden(true)
       
    }
    
    var verificationInstruction: some View {
        VStack(spacing: 20.0) {
            HStack {
                Button {
                    debugPrint("action back")
                  //  regulaResetVerificationFullProcess()
                    self.dismiss()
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
                Text(LocalizedText.regula_verification.localized())
                    .font(MeiFontMontserrat.bold(size: 16.0))
                    .padding(.trailing, 20.0)
                Spacer()
            }
            ScrollView {
                VStack(alignment: .leading, spacing: 20.0) {
                    VStack(alignment: .leading) {
                        Text(LocalizedText.regula_step1.localized())
                            .font(MeiFontMontserrat.medium(size: 14.0))
                        HStack {
                            Image("regula_front_side")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(maxWidth: (.infinity/2)-30)
                            Spacer()
                            Button(action: /*@START_MENU_TOKEN@*/{}/*@END_MENU_TOKEN@*/, label: {
                                Image("regula_arrow")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 11.0, height: 11.0)
                            })
                            .frame(width: 28.0, height: 28.0)
                            Spacer()
                            Image("regula_back_side")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(maxWidth: (.infinity/2)-30)
                        }
                  
                    }
             
                    VStack(alignment: .leading) {
                        Text(LocalizedText.regula_step2.localized())
                            .font(MeiFontMontserrat.medium(size: 14.0))
                        HStack {
                                Image("regula_left")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    
                                    .frame(width: 94.0, height: 94.0)
                                
                                Spacer()
                                
                                Image("regula_center")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                  
                                    .frame(width: 94.0, height: 94.0)
                            
                                Spacer()
                                
                                
                                Image("regula_right")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    
                                    .frame(width: 94.0, height: 94.0)
                                
                        }
                        
                        
                    }
                }
            }
          
            Button {
                debugPrint("action verify")
                self.isIDVerification = true
            } label: {
                Text(LocalizedText.regula_start_verification.localized().uppercased())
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
        .navigationDestination(isPresented: $isIDVerification, destination: {
            IDVerification()
        })
        .padding()
    }
    
    var verificationSuccess: some View {
        ZStack {
            VStack(spacing: 20.0) {
                HStack {
                    Button {
                        debugPrint("action back")
                      //  regulaResetVerificationFullProcess()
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
                    Text(LocalizedText.regula_verification.localized())
                        .font(MeiFontMontserrat.bold(size: 16.0))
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
                    Text("verificationMessageWithStatus().1")
                        .font(MeiFontMontserrat.bold(size: 16.0))
                        .multilineTextAlignment(.center)
                        .padding()
                        .padding(.top,60.0)
                }.padding(.bottom,(UIScreen.main.bounds.height*30)/100)
                Spacer()
                Button {
                    debugPrint("back to home")
                  //  regulaResetVerificationFullProcess()
                    dismiss()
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
                       // regulaResetVerificationFullProcess()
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
                        .font(MeiFontMontserrat.bold(size: 16.0))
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
                    Text("verificationMessageWithStatus().1")
                        .font(MeiFontMontserrat.bold(size: 16.0))
                        .multilineTextAlignment(.center)
                        .padding()
                        .padding(.top,60.0)
                }.padding(.bottom,(UIScreen.main.bounds.height*30)/100)
                Spacer()
                Button {
                    debugPrint("try again")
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
    StepForVerification()
}
