//
//  IDVerification.swift
//  MEI
//
//  Created by ios6 on 11/09/25.
//

import SwiftUI

struct IDVerification: View {
    
    @EnvironmentObject var appRootManager: AppRootManager
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = IDVerificationViewModel()
    @StateObject private var cameraManager = CameraManager()
    @State private var isDismiss = false
    @StateObject private var face = FaceFacadee()
    enum ActiveAlert: Identifiable {
        case showingAlertForFrontImg
        case showingAlert
        case showingAlertForFrontSelfi
        
        var id: Int {
            switch self {
            case .showingAlertForFrontImg: return 0
            case .showingAlert: return 1
            case .showingAlertForFrontSelfi: return 2
            }
        }
    }

    @State private var activeAlert: ActiveAlert? = nil

    
    
    var body: some View {
        if(viewModel.showVerifyStatus){
            VStack(){
                if viewModel.isVerifySuccessfully {
                    verificationSuccess
                }else {
                    verificationFailed
                }
            }
            .navigationBarHidden(true)
        }
        else {
            ZStack {
                GeometryReader{ geomatry in
                    VStack(){
                        settingsHeader
                        ScrollView(.vertical, showsIndicators: false) {
                            // for card verification
                            
                            VStack (alignment: .leading, spacing: 0){
                                
                                Text(LocalizedText.step_1_Id_Verification.localized()).font(MeiFontMontserrat.medium(size: 14)).padding(.bottom,11)
                                Text(LocalizedText.please_upload_your_ID_Front_and_Back_photo_below_to_complete_your_first_step_of_verification.localized()) .font(MeiFontMontserrat.medium(size: 11))
                                VStack(alignment: .trailing,spacing: 0){
                                    VStack(spacing: 0) {
                                        if viewModel.idProofFront.pngData() != UIImage(named: "placeholder_profile")?.pngData() {
                                            
                                            Image(uiImage: viewModel.idProofFront)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(maxWidth: .infinity)
                                                .frame(height: UIScreen.main.bounds.width / 2.2)
                                                .clipped()
                                        } else {
                                            VStack(spacing: 0) {
                                                Text(LocalizedText.Upload_Front_Side_of_your_ID.localized())
                                                    .font(.system(size: 14))
                                                    .padding(.bottom, 12)
                                                    .padding(.horizontal, 12)
                                                    .multilineTextAlignment(.center)
                                                
                                                Button(action: {
                                                    DispatchQueue.main.async {
                                                        viewModel.showPhotoPickerOption = true
                                                        viewModel.selectedProofType = "0"
                                                    }
                                                }) {
                                                    Text(LocalizedText.Upload_plus.localized())
                                                        .font(MeiFontMontserrat.medium(size: 14))
                                                        .foregroundColor(MeiColor.black)
                                                        .padding(.vertical, 5)
                                                        .padding(.horizontal, 22)
                                                        .overlay(
                                                            Capsule()
                                                                .stroke(MeiColor.black, lineWidth: 1)
                                                        )
                                                }
                                            }
                                            .frame(height: UIScreen.main.bounds.width / 2.2)
                                            //.frame(maxWidth: .infinity, maxHeight: .infinity)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                    //                            .aspectRatio(1.6, contentMode: .fit)
                                    .background(MeiColor.lightPink3)
                                    .cornerRadius(20)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(MeiColor.lightPink3)
                                    )
                                    .padding(.top, 32)
                                    .padding(.horizontal, 22)
                                    
                                    if viewModel.idProofFront.pngData() != UIImage(named: "placeholder_profile")?.pngData() {
                                        Button(action: {
                                            viewModel.idProofFront = UIImage(named: "placeholder_profile")!
                                            print("REMOVE BUTTON FRONT")
                                        }) {
                                            Text(LocalizedText.Remove.localized())
                                                .foregroundColor(MeiColor.red)
                                                .font(MeiFontMontserrat.medium(size: 11))
                                                .underline()
                                                .contentShape(Rectangle())
                                                .padding(.top,4)
                                                .padding(.trailing,20)
                                        }
                                    }
                                }
                                VStack(){}
                                    .padding(.top,20)
                                
                                // for back side
                                VStack(alignment: .trailing,spacing: 0){
                                    VStack(spacing: 0) {
                                        if viewModel.idProofBack.pngData() != UIImage(named: "placeholder_profile")?.pngData() {
                                            VStack(){
                                                Image(uiImage: viewModel.idProofBack)
                                                    .resizable()
                                                    .scaledToFill()
                                                    .frame(maxWidth: .infinity)
                                                    .frame(height: UIScreen.main.bounds.width / 2.2)
                                                    .clipped()
                                            }
                                            .frame(height: UIScreen.main.bounds.width / 2.2)
                                            
                                        } else {
                                            VStack(spacing: 0) {
                                                Text(LocalizedText.Upload_Back_Side_of_your_ID.localized())
                                                    .font(.system(size: 14))
                                                    .padding(.bottom, 12)
                                                    .padding(.horizontal, 12)
                                                    .multilineTextAlignment(.center)
                                                
                                                Button(action: {
                                                    DispatchQueue.main.async {
                                                        viewModel.showPhotoPickerOption = true
                                                        viewModel.selectedProofType = "1"
                                                    }
                                                    
                                                }) {
                                                    Text(LocalizedText.Upload_plus.localized())
                                                        .font(MeiFontMontserrat.medium(size: 14))
                                                        .foregroundColor(MeiColor.black)
                                                        .padding(.vertical, 5)
                                                        .padding(.horizontal, 22)
                                                        .overlay(
                                                            Capsule()
                                                                .stroke(MeiColor.black, lineWidth: 1)
                                                        )
                                                }
                                            }
                                            .frame(height: UIScreen.main.bounds.width / 2.2)
                                            // .frame(maxWidth: .infinity, maxHeight: .infinity)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                    //                                .aspectRatio(1.6, contentMode: .fit)
                                    .background(MeiColor.lightPink3)
                                    .cornerRadius(20)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(MeiColor.lightPink3)
                                    )
                                    .padding(.horizontal, 22)
                                    
                                    
                                    if viewModel.idProofBack.pngData() != UIImage(named: "placeholder_profile")?.pngData() {
                                        
                                        Button(action: {
                                            viewModel.idProofBack = UIImage(named: "placeholder_profile")!
                                            print("REMOVE BUTTON BACK")
                                        }) {
                                            Text((LocalizedText.Remove.localized()).uppercased())
                                                .foregroundColor(MeiColor.red)
                                                .font(MeiFontMontserrat.medium(size: 11))
                                                .underline()
                                        }.padding(.trailing,20)
                                            .padding(.top,4)
                                        
                                    }
                                }
                            }
                            
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal,16)
                            .padding(.vertical,20)
                            .background(MeiColor.white)
                            .cornerRadius(15)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(MeiColor.lightGray, lineWidth: 1)
                            )
                            
                            // For Face veri.
                            
                            VStack (alignment: .leading, spacing: 0){
                                Text(LocalizedText.Step_2_Face_Verification.localized()).font(MeiFontMontserrat.medium(size: 14)).padding(.bottom,11)
                                Text(LocalizedText.Take_a_picture_of_yourself_to_match_your_face_to_your_ID_photo.localized()) .font(MeiFontMontserrat.medium(size: 11))
                                
                                // for front side
                                VStack(alignment: .trailing,spacing: 0){
                                    VStack(spacing: 0) {
                                        if viewModel.picture.pngData() != UIImage(named: "placeholder_profile")?.pngData() {
                                            Image(uiImage: viewModel.picture)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(maxWidth: .infinity)
                                                .frame(height: UIScreen.main.bounds.width / 2.2)
                                                .clipped()
                                        } else {
                                            VStack(spacing: 0) {
                                                Text(LocalizedText.Click_here_to_take_a_picture_of_yourself.localized())
                                                    .font(.system(size: 14))
                                                    .padding(.bottom, 12)
                                                    .padding(.horizontal, 12)
                                                    .multilineTextAlignment(.center)
                                                
                                                
                                                Button(action: {
                                                    viewModel.picture = UIImage(named: "placeholder_profile")!
                                                    //  DispatchQueue.main.async {
                                                    
                                                    // viewModel.showPhotoPickerOption = true
                                                    // viewModel.selectedProofType = "2"
                                                    face.livenessResultsReady = false
                                                    face.livenessResponse = nil
                                                    face.showLiveness()
                                                    // }
                                                }) {
                                                    HStack(spacing: 5) {
                                                        Image("Camera")
                                                        Text(LocalizedText.Take_Selfie.localized())
                                                            .font(MeiFontMontserrat.medium(size: 14))
                                                            .foregroundColor(MeiColor.black)
                                                            .underline()
                                                    }
                                                }
                                            }
                                            .frame(height: UIScreen.main.bounds.width / 2.2)
                                           // .frame(maxWidth: .infinity, maxHeight: .infinity)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
//                                    .aspectRatio(1.6, contentMode: .fit)
                                    .background(MeiColor.lightPink3)
                                    .cornerRadius(20)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(MeiColor.lightPink3)
                                    )
                                    .padding(.top, 32)
                                    .padding(.horizontal, 22)
                                    
                                    if viewModel.picture.pngData() != UIImage(named: "placeholder_profile")?.pngData() {
                                        Button(action: {
                                            viewModel.picture = UIImage(named: "placeholder_profile")!
                                            print("REMOVE BUTTON")
                                        }) {
                                            Text((LocalizedText.Remove.localized()).uppercased())
                                                .foregroundColor(MeiColor.red)
                                                .font(MeiFontMontserrat.medium(size: 11))
                                                .underline()
                                        }.padding(.trailing,20)
                                            .padding(.top,4)
                                    }
                                }.padding(.bottom,8)
                            }
                            .onChange(of: face.livenessResultsReady ) {
                                isReady in
                                guard isReady, let response = face.livenessResponse else {
                                    print("LIVENESS NOT READY OR FAILED")
                                    return
                                }
                                
                                
                                if let uiImage = response.image {
                                    if (response.error?.localizedDescription ?? "") == "" {
                                        DispatchQueue.main.async {
                                            viewModel.picture = uiImage
                                            print("LIVENESS WORKING, image set")
                                        }
                                    }
//                                    viewModel.picture = uiImage
                                    print("LIVENESS WORKING, image set")
                                } else {
                                    print("No image in response")
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal,16)
                            .padding(.vertical,12)
                            .background(MeiColor.white)
                            .cornerRadius(15)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(MeiColor.lightGray, lineWidth: 1)
                            )
                            .padding(.top,20)
                        }
                        Spacer()
                        
                        Button {
                            if viewModel.idProofFront.pngData() == UIImage(named: "placeholder_profile")?.pngData(){
                                activeAlert = .showingAlertForFrontImg
                            }else if viewModel.picture.pngData() == UIImage(named: "placeholder_profile")?.pngData(){
                                activeAlert = .showingAlertForFrontSelfi
                            }else{
                                print("idProofBack \(viewModel.idProofBack)")
                                viewModel.verifyDocumentApi()
                            }
                            
                        } label: {
                            Text(((LocalizedText.Verify.localized()).uppercased()))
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
                    .alert(item: $activeAlert) { alertType in
                        switch alertType {
                        case .showingAlertForFrontImg:
                            return Alert(
                                title: Text(LocalizedText.alert.localized().capitalized),
                                message: Text(LocalizedText.Please_upload_front_side_of_your_ID_card.localized()),
                                dismissButton: .default(Text(LocalizedText.ok.localized().uppercased()))
                            )
                        case .showingAlert:
                            return Alert(
                                title: Text(LocalizedText.alert.localized().capitalized),
                                message: Text(viewModel.alertMessage ?? ""),
                                dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
                                    if isDismiss {
                                        actionBackButton()
                                    } else if viewModel.alertMessage == LocalizedText.go_to_settings_and_allow_the_required_permissions.localized() {
                                        cameraManager.openAppSettings()
                                    }
                                }
                            )
                        case .showingAlertForFrontSelfi :
                            return Alert(
                                title: Text(LocalizedText.alert.localized().capitalized),
                                message: Text(LocalizedText.Please_upload_your_selfie.localized()),
                                dismissButton: .default(Text(LocalizedText.ok.localized().uppercased()))
                            )
                        }
                    }
                    
                }
//                .navigationDestination(isPresented: $viewModel.showVerifyStatus, destination: {
//                    VerifyStatusView(msg : viewModel.verifyDoc?.message ?? "" , isVerify: viewModel.isVerifySuccessfully)
//                })
                .navigationBarHidden(true)
                .padding(.horizontal, )
                .padding(.bottom, 26).padding(.top,20)
                .frame(maxHeight: .infinity, alignment: .top)
                .shadow(color: MeiColor.black.opacity(0.13), radius: 4, x: 0, y: 0)
                .sheet(isPresented: $viewModel.showPhotoLibrary) {
                    ImagePickerForAspectRatio(sourceType: .photoLibrary, selectedImage: selectedProofBinding)
                    //  ImagePicker(sourceType: .photoLibrary, selectedImage: selectedProofBinding)
                    
                }
                .sheet(isPresented: $viewModel.showCamera) {
                    
                    ImagePickerForAspectRatio(sourceType: .camera, selectedImage: selectedProofBinding)
                
                    
                }
                
                .alert(LocalizedText.app_name.localized(), isPresented: $viewModel.showPhotoPickerOption) {
                    if viewModel.selectedProofType != "2" {
                        Button(LocalizedText.photo_library.localized(), role: .destructive) {
                            viewModel.showPhotoLibrary = true
                        }
                    }
                    
                    Button(LocalizedText.camera.localized(), role: .destructive) {
                        if Utility().isCameraAvailable() == true {
                            cameraManager.checkCameraPermission { isGranted, permissionStatus in
                                if permissionStatus == .notDetermined {
                                    if isGranted {
                                        viewModel.showCamera = true
                                    }
                                } else if permissionStatus != .notDetermined && isGranted {
                                    viewModel.showCamera = true
                                } else {
                                    viewModel.alertMessage = LocalizedText.go_to_settings_and_allow_the_required_permissions.localized()
                                    activeAlert = .showingAlert
                                    // self.showingAlert = true
                                }
                            }
                        } else {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                self.viewModel.alertMessage = LocalizedText.camera_is_not_available.localized()
                                activeAlert = .showingAlert
                                //self.showingAlert = true
                            }
                        }
                    }
                    Button(LocalizedText.cancel.localized(), role: .cancel) {}
                } message: {
                    Text(LocalizedText.choose_photo_by.localized())
                }
                
                if viewModel.isLoading {
                    SpinnerView()
                }
            }
        }
    }
    
    var settingsHeader: some View {
        HStack(spacing:0.0) {
            Button {
                actionBackButton()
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
    
    
    
    var verificationFailed: some View {
        ZStack {
            VStack(spacing: 20.0) {
                HStack {
                    Button {
                        debugPrint("action back")
//                      //  viewModel.showSettingView = true
//                       // regulaResetVerificationFullProcess()
//                        if appRootManager.currentRoot == .showDashboard {
//                            appRootManager.currentRoot = .dashboard
//                        } else {
//                            appRootManager.currentRoot = .showDashboard
//                        }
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
                    Text(viewModel.verifyDoc?.message ?? "")
                        .font(MeiFontMontserrat.bold(size: 16.0))
                        .multilineTextAlignment(.center)
                        .padding()
                        .padding(.top,60.0)
                }.padding(.bottom,(UIScreen.main.bounds.height*30)/100)
                Spacer()
                Button {
                    debugPrint("try again")
//                    viewModel.showSettingView = true
                   dismiss()
//                    if appRootManager.currentRoot == .showDashboard {
//                        appRootManager.currentRoot = .dashboard
//                    } else {
//                        appRootManager.currentRoot = .showDashboard
//                    }
//                    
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
                    Text(viewModel.verifyDoc?.message ?? "")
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
    
    
 
    
    private var selectedProofBinding: Binding<UIImage> {
        switch viewModel.selectedProofType {
        case "0":
            return $viewModel.idProofFront
        case "1":
            return $viewModel.idProofBack
        case "2":
            return $viewModel.picture
        default:
            return $viewModel.idProofFront // fallback
        }
    }
    
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("setting: action back button")
        self.dismiss()
    }
}

//#Preview {
//    IDVerification()
//}



