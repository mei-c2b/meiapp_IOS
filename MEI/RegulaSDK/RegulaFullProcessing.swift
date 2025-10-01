////
////  RegulaFullProcessing.swift
////  RegulaDocumentReaderSwiftUI
////
////  Created by Visions  IOS on 31/01/25.
////
//
//import SwiftUI
//import DocumentReader
//import FaceSDK
//
//struct RegulaFullProcessing: View {
//    
//    @ObservedObject
//    var reader: ReaderFacade
//    
//    @ObservedObject
//    var face: FaceFacadee
//    
//    @State
//    private var isScannerPresented = false
//    @State
//    private var isGalleryPresented = false
//    
//    @State private var isLoaded = false
//    @State private var matchedFaceApiCount = 0
//    
//    @State private var isInitializedError = ""
//
//    @Environment(\.dismiss) var dismiss
//    
//    private enum Position {
//        case first
//        case second
//    }
//    
//    @State private var similarityLabel: String = ""
//    @State private var similarityDouble: String = ""
////    @State private var faceSDKResponseError: String = ""
//   
//    
//    @State private var showVerificationResult = false
//    @StateObject private var viewModel = FullProccessingViewModel()
//    @State private var showingAlert = false
//    
//    var destinationURL: URL {
//        // Save the file in the Documents directory
//        let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
//        return documentsDirectory.appendingPathComponent("regula_sdk_logs")
//    }
//    
//    var body: some View {
////        NavigationStack {
//        if reader.isInitialized && !reader.isProcessing {
//                ZStack {
////                    VStack {
//                        
////                        Button("Regula Verification") {
////                          print("Some message")
////                        }
////                        .padding(10)
////                        .background(Color.accentColor)
////                        .foregroundColor(.white)
////                        .cornerRadius(8)
////                        .fullScreenCover(isPresented: $isScannerPresented, content: {
////                            CameraView(reader: reader)
////                        })
//                    
//                    if isScannerPresented == false && reader.areResultsReady == false {
//                        verificationInstruction
//                    }
//                    
//                        
//                    if face.livenessResultsReady == false {
//                        VStack(spacing: 60) {
//                            
//                        }
//                        .onChange(of: reader.areResultsReady) { newValue in
//                            print("showLiveness: ", newValue)
//                            if newValue == true {
//                                face.showLiveness()
//                            }
//                        }
//                        .onChange(of: isScannerPresented) { newValue in
//                            print("isScannerPresented: ", newValue)
//                            if newValue == false && reader.areResultsReady == false {
//                                viewModel.approvalStatus = UserUpdateApprovalStatus.pending.rawValue
//                                viewModel.statusReason = ""
//                                viewModel.documentVerificationResponse = regulaVerificationResponseJsonString()
//                                viewModel.callUserUpdateApprovalStatusApi { status, message in
//                                        print("isScannerPresented status changed: \(isScannerPresented)")
//                                    print("callUserUpdateApprovalStatusApi called (reader.areResultsReady: false)")
//                                }
//                            }
//                        }
//                    }else {
//                       
//                    }
//                 
//                        
////                    if face.livenessResultsReady == false {
////                        NavigationLink("", isActive: $reader.areResultsReady) {
////                            //                        ResultsView(reader: reader)
////                            if face.isInitialized {
////                                VStack(spacing: 60) {
////
////                                    Text("Selfi time!")
////                                        .font(.title)
////                                        .padding(.top, 44)
////
////
////                                    Text("Get ready")
////                                        .font(.title2)
////
////                                    HStack {
////                                        Spacer()
////                                        Image(systemName: "circle.badge.checkmark")
////                                            .aspectRatio(contentMode: .fit)
////                                            .tint(.green)
////                                            .frame(width: 30, height: 30)
////                                        Text("Good illumination")
////                                            .font(.title3)
////                                        Spacer()
////                                    }
////
////                                    HStack {
////                                        Spacer()
////                                        Image(systemName: "circle.badge.checkmark")
////                                            .aspectRatio(contentMode: .fit)
////                                            .tint(.green)
////                                            .frame(width: 30, height: 30)
////                                        Text("No accessories: glasses")
////                                            .font(.title3)
////                                        Spacer()
////                                    }
////
////                                    HStack {
////                                        Spacer()
////                                        Image(systemName: "circle.badge.checkmark")
////                                            .aspectRatio(contentMode: .fit)
////                                            .tint(.green)
////                                            .frame(width: 30, height: 30)
////                                        Text("Camera at eye level")
////                                            .font(.title3)
////                                        Spacer()
////                                    }
////                                    Spacer()
////                                    Button("Go") {
////                                        face.showLiveness()
////                                    }
////                                    .frame(width: 100)
////                                    .padding(10)
////                                    .background(Color.accentColor)
////                                    .foregroundColor(.white)
////                                    .cornerRadius(22)
////                                    .padding(.bottom,44)
////
////                                    //                                Button("Face Capture") {
////                                    //                                    face.showFaceCapture()
////                                    //                                }
////                                    //                                .frame(width: 120)
////                                    //                                .padding(10)
////                                    //                                .background(Color.accentColor)
////                                    //                                .foregroundColor(.white)
////                                    //                                .cornerRadius(8)
////                                    //                                Button("Liveness") {
////                                    //                                    face.showLiveness()
////                                    //                                }
////                                    //                                .frame(width: 120)
////                                    //                                .padding(10)
////                                    //                                .background(Color.accentColor)
////                                    //                                .foregroundColor(.white)
////                                    //                                .cornerRadius(8)
//////                                }.navigationDestination(isPresented: $face.faceCaptureResultsReady) {
//////                                    FaceCaptureResultsView(face: face)
//////                                }.navigationDestination(isPresented: $face.livenessResultsReady) {
//////                                    LivenessResultsView(face: face)
////                                }
////                            } else {
////                                Text("Initializing...")
////                            }
////                        }.hidden()
////                    }
//                    
//                    
////                    }
////                    if face.livenessResultsReady == false && reader.areResultsReady {
////                        if face.isInitialized {
////                            Spacer().onAppear() {
////                                if face.livenessResultsReady == false && reader.areResultsReady {
////                                    face.showLiveness()
////                                }
////                            }
////                        }
////                    }
//////                            VStack(spacing: 60) {
//////
//////                                Text("Selfi time!")
//////                                    .font(.title)
//////                                    .padding(.top, 44)
//////
//////
//////                                Text("Get ready")
//////                                    .font(.title2)
//////
//////                                HStack {
//////                                    Spacer()
//////                                    Image(systemName: "circle.badge.checkmark")
//////                                        .aspectRatio(contentMode: .fit)
//////                                        .tint(.green)
//////                                        .frame(width: 30, height: 30)
//////                                    Text("Good illumination")
//////                                        .font(.title3)
//////                                    Spacer()
//////                                }
//////
//////                                HStack {
//////                                    Spacer()
//////                                    Image(systemName: "circle.badge.checkmark")
//////                                        .aspectRatio(contentMode: .fit)
//////                                        .tint(.green)
//////                                        .frame(width: 30, height: 30)
//////                                    Text("No accessories: glasses")
//////                                        .font(.title3)
//////                                    Spacer()
//////                                }
//////
//////                                HStack {
//////                                    Spacer()
//////                                    Image(systemName: "circle.badge.checkmark")
//////                                        .aspectRatio(contentMode: .fit)
//////                                        .tint(.green)
//////                                        .frame(width: 30, height: 30)
//////                                    Text("Camera at eye level")
//////                                        .font(.title3)
//////                                    Spacer()
//////                                }
//////                                Spacer()
//////                                Button("Go") {
//////                                    face.showLiveness()
//////                                }
//////                                .frame(width: 100)
//////                                .padding(10)
//////                                .background(Color.accentColor)
//////                                .foregroundColor(.white)
//////                                .cornerRadius(22)
//////                                .padding(.bottom,44)
//////
//////                            }
//////                            .background(.white)
//////                            .navigationDestination(isPresented: $face.livenessResultsReady) {
//////                                LivenessResultsView(face: face)
//////                            }
////                        } else {
////                            VStack(spacing: 60) {
////                                Spacer()
////                                Text("Initializing...")
////                                Spacer()
////                            }
////                            .background(.white)
////                        }
////                    }
//                    if face.livenessResultsReady {
////                        CompareResultsView(reader: reader, face: face)
////                        .background(.white)
//                        if showVerificationResult == false {
//                            ProgressView().progressViewStyle(.circular)
////                                .background(.white)
//                                .onAppear() {
//                                    handleMatchButtonPress()
//                                }
//                        } else {
//                           let resuls = verificationMessageWithStatus()
//                            if resuls.0 {
//                                verificationSuccess
//                                    .onAppear() {
//                                        viewModel.statusReason = resuls.3.rawValue
//                                        viewModel.approvalStatus = resuls.2.rawValue
//                                    }
//                            } else {
//                                verificationFailed
//                                    .onAppear() {
//                                        viewModel.statusReason = resuls.3.rawValue
//                                        viewModel.approvalStatus = resuls.2.rawValue
//                                    }
//                            }
//                        }
//                    }
//                }
//                .fullScreenCover(isPresented: $isScannerPresented, content: {
//                    CameraView(reader: reader)
//                })
//                .padding()
//                .navigationBarHidden(true)
//                .onAppear() {
//                    if isLoaded == false {
//                        self.isLoaded = true
////                        self.regulaVerificationFullProcess()
//                    }
//                }
//        } else if reader.isProcessing {
//            ProgressView().progressViewStyle(.circular)
//                .navigationBarHidden(true)
//        } else if isInitializedError.isEmpty == false {
//            
//            verificationInitializedError
//            } else {
//                Text("Initializing ...")
//                    .navigationBarHidden(true)
//                    .onAppear() {
////                        reader.updateDB()
//                        // Set a timeout for initialization
//                        let timeout = DispatchTime.now() + 10 // Set your desired timeout duration
//                        DispatchQueue.main.asyncAfter(deadline: timeout) {
//                            if !reader.isInitialized {
//                                self.isInitializedError = "Timeout: SDK took too long to initialize."
//                            }
//                        }
//                    }
//            }
////        }
//    }
//    
//    var verificationInitializedError: some View {
//        VStack(spacing: 20.0) {
//            HStack {
//                Button {
//                    debugPrint("action back")
//                    regulaResetVerificationFullProcess()
//                    dismiss()
//                } label: {
//                    Image(.iconBack)
//                        .renderingMode(.template)
//                        .tint(MeiColor.black)
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 8, height: 13)
//                        .padding(.vertical, 9.5)
//                        .padding(.leading, 3.0)
//                        .padding(.trailing, 13.0)
//                }
//                .frame(width: 20, height: 20)
//                Spacer()
//                Text(LocalizedText.regula_verification.localized())
//                    .font(MeiFontMontserrat.bold(size: 16.0))
//                    .padding(.trailing, 20.0)
//                Spacer()
//            }
////            ScrollView {
//                VStack(spacing: 20.0) {
//                    Spacer()
//                    Text(isInitializedError)
//                        .font(MeiFontMontserrat.medium(size: 14.0))
//                    Text(LocalizedText.regula_retry.localized())
//                        .font(MeiFontMontserrat.bold(size: 18.0))
//                        .foregroundColor(.mediumRed)
//                        .padding()
//                        .onTapGesture {
//                            debugPrint("retry")
//                            reader.start()
//                            isInitializedError = ""
//                        }
//                    Spacer()
//                }
////            }
//          
////            Button {
////                debugPrint("retry")
////                reader.start()
////            } label: {
////                Text(LocalizedText.regula_retry.localized().uppercased())
////                    .font(MeiFontMontserrat.extraBold(size: 16.0))
////                    .foregroundColor(MeiColor.white)
////                    .frame(maxWidth: .infinity)
////                    .contentShape(Rectangle())
////            }
////            .frame(maxWidth: .infinity)
////            .frame(height: 50)
////            .background(LinearGradient.buttonGradient)
////            .clipShape(RoundedRectangle(cornerRadius: 7.0))
//        }
//        .padding()
//        .navigationBarHidden(true)
//    }
//    
//    var verificationInstruction: some View {
//        VStack(spacing: 20.0) {
//            HStack {
//                Button {
//                    debugPrint("action back")
//                    regulaResetVerificationFullProcess()
//                    dismiss()
//                } label: {
//                    Image(.iconBack)
//                        .renderingMode(.template)
//                        .tint(MeiColor.black)
//                        .aspectRatio(contentMode: .fit)
//                        .frame(width: 8, height: 13)
//                        .padding(.vertical, 9.5)
//                        .padding(.leading, 3.0)
//                        .padding(.trailing, 13.0)
//                }
//                .frame(width: 20, height: 20)
//                Spacer()
//                Text(LocalizedText.regula_verification.localized())
//                    .font(MeiFontMontserrat.bold(size: 16.0))
//                    .padding(.trailing, 20.0)
//                Spacer()
//            }
//            ScrollView {
//                VStack(spacing: 20.0) {
//                    VStack(alignment: .leading) {
//                        Text(LocalizedText.regula_step1.localized())
//                            .font(MeiFontMontserrat.medium(size: 14.0))
//                        HStack {
//                            Image("regula_front_side")
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .frame(maxWidth: (.infinity/2)-30)
//                            Spacer()
//                            Button(action: /*@START_MENU_TOKEN@*/{}/*@END_MENU_TOKEN@*/, label: {
//                                Image("regula_arrow")
//                                    .resizable()
//                                    .aspectRatio(contentMode: .fit)
//                                    .frame(width: 11.0, height: 11.0)
//                            })
//                            .frame(width: 28.0, height: 28.0)
//                            Spacer()
//                            Image("regula_back_side")
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .frame(maxWidth: (.infinity/2)-30)
//                        }
//                  
//                    }
//             
//                    VStack(alignment: .leading) {
//                        Text(LocalizedText.regula_step2.localized())
//                            .font(MeiFontMontserrat.medium(size: 14.0))
//                        HStack {
//                                Image("regula_left")
//                                    .resizable()
//                                    .aspectRatio(contentMode: .fit)
//                                    
//                                    .frame(width: 94.0, height: 94.0)
//                                
//                                Spacer()
//                                
//                                Image("regula_center")
//                                    .resizable()
//                                    .aspectRatio(contentMode: .fit)
//                                  
//                                    .frame(width: 94.0, height: 94.0)
//                            
//                                Spacer()
//                                
//                                
//                                Image("regula_right")
//                                    .resizable()
//                                    .aspectRatio(contentMode: .fit)
//                                    
//                                    .frame(width: 94.0, height: 94.0)
//                                
//                        }
//                        
//                        
//                    }
//                }
//            }
//          
//            Button {
//                debugPrint("action verify")
//                self.regulaVerificationFullProcess()
//            } label: {
//                Text(LocalizedText.regula_start_verification.localized().uppercased())
//                    .font(MeiFontMontserrat.extraBold(size: 16.0))
//                    .foregroundColor(MeiColor.white)
//                    .frame(maxWidth: .infinity)
//                    .contentShape(Rectangle())
//            }
//            .frame(maxWidth: .infinity)
//            .frame(height: 50)
//            .background(LinearGradient.buttonGradient)
//            .clipShape(RoundedRectangle(cornerRadius: 7.0))
//        }
//        .padding()
//    }
//    
//    var verificationSuccess: some View {
//        ZStack {
//            VStack(spacing: 20.0) {
//                HStack {
//                    Button {
//                        debugPrint("action back")
//                        regulaResetVerificationFullProcess()
//                        dismiss()
//                    } label: {
//                        Image(.iconBack)
//                            .renderingMode(.template)
//                            .tint(MeiColor.black)
//                            .aspectRatio(contentMode: .fit)
//                            .frame(width: 8, height: 13)
//                            .padding(.vertical, 9.5)
//                            .padding(.leading, 3.0)
//                            .padding(.trailing, 13.0)
//                    }
//                    .frame(width: 20, height: 20)
//                    Spacer()
//                    Text(LocalizedText.regula_verification.localized())
//                        .font(MeiFontMontserrat.bold(size: 16.0))
//                        .frame(alignment: .center)
//                        .multilineTextAlignment(.center)
//                        .padding(.trailing, 20.0)
//                    Spacer()
//                }
//                Spacer()
//                VStack{
//                    Image(systemName: "checkmark.circle")
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .foregroundColor(MeiColor.green)
//                        .frame(width: 94.0, height: 94.0)
//                    Text(verificationMessageWithStatus().1)
//                        .font(MeiFontMontserrat.bold(size: 16.0))
//                        .multilineTextAlignment(.center)
//                        .padding()
//                        .padding(.top,60.0)
//                }.padding(.bottom,(UIScreen.main.bounds.height*30)/100)
//                Spacer()
//                Button {
//                    debugPrint("back to home")
//                    regulaResetVerificationFullProcess()
//                    dismiss()
//                } label: {
//                    Text(LocalizedText.ok.localized())
//                        .font(MeiFontMontserrat.extraBold(size: 16.0))
//                        .foregroundColor(MeiColor.white)
//                        .frame(maxWidth: .infinity)
//                        .contentShape(Rectangle())
//                }
//                .frame(maxWidth: .infinity)
//                .frame(height: 50)
//                .background(LinearGradient.buttonGradient)
//                .clipShape(RoundedRectangle(cornerRadius: 7.0))
//            }
//            .padding()
////            .alert(isPresented: $showingAlert) {
////                Alert(title: Text(LocalizedText.alert.localized().capitalized), message: Text(viewModel.errorMessage ?? ""), dismissButton: .default(Text(LocalizedText.ok.localized().uppercased())) {
////                    dismiss()
////                })
////            }
//            .task {
//                viewModel.documentVerificationResponse = regulaVerificationResponseJsonString()
//                viewModel.callUserUpdateApprovalStatusApi { status, message in
////                    self.showingAlert = status
//                    print("callUserUpdateApprovalStatusApi called on success")
//                }
//            }
//            if viewModel.isLoading {
//                SpinnerView()
//            }
//        }
//    }
//    
//    var verificationFailed: some View {
//        ZStack {
//            VStack(spacing: 20.0) {
//                HStack {
//                    Button {
//                        debugPrint("action back")
//                        regulaResetVerificationFullProcess()
//                        dismiss()
//                    } label: {
//                        Image(.iconBack)
//                            .renderingMode(.template)
//                            .tint(MeiColor.black)
//                            .aspectRatio(contentMode: .fit)
//                            .frame(width: 8, height: 13)
//                            .padding(.vertical, 9.5)
//                            .padding(.leading, 3.0)
//                            .padding(.trailing, 13.0)
//                    }
//                    .frame(width: 20, height: 20)
//                    Spacer()
//                    Text(LocalizedText.regula_verification.localized().uppercased())
//                        .font(MeiFontMontserrat.bold(size: 16.0))
//                        .frame(alignment: .center)
//                        .multilineTextAlignment(.center)
//                        .padding(.trailing, 20.0)
//                    Spacer()
//                }
//                Spacer()
//                VStack{
//                    Image(systemName: "xmark.circle")
//                        .resizable()
//                        .aspectRatio(contentMode: .fit)
//                        .foregroundColor(MeiColor.mediumRed)
//                        .frame(width: 94.0, height: 94.0)
//                    Text(verificationMessageWithStatus().1)
//                        .font(MeiFontMontserrat.bold(size: 16.0))
//                        .multilineTextAlignment(.center)
//                        .padding()
//                        .padding(.top,60.0)
//                }.padding(.bottom,(UIScreen.main.bounds.height*30)/100)
//                Spacer()
//                Button {
//                    debugPrint("try again")
//                    self.regulaTryAgainVerificationFullProcess()
//                } label: {
//                    Text(LocalizedText.regula_try_again.localized().uppercased())
//                        .font(MeiFontMontserrat.extraBold(size: 16.0))
//                        .foregroundColor(MeiColor.white)
//                        .frame(maxWidth: .infinity)
//                        .contentShape(Rectangle())
//                }
//                .frame(maxWidth: .infinity)
//                .frame(height: 50)
//                .background(LinearGradient.buttonGradient)
//                .clipShape(RoundedRectangle(cornerRadius: 7.0))
//            }
//            .padding()
//            .task {
//                viewModel.documentVerificationResponse = regulaVerificationResponseJsonString()
//                viewModel.callUserUpdateApprovalStatusApi { status, message in
//                    print("callUserUpdateApprovalStatusApi called on failed")
//                }
//            }
//            if viewModel.isLoading {
//                SpinnerView()
//            }
//        }
//    }
//    
//    func regulaVerificationFullProcess() {
//        face.livenessResponse = nil
//        face.faceCaptureResultsReady = false
//        reader.selectedScenario = "FullProcess"
//        print(reader.selectedScenario)
////        isScannerPresented.toggle()
//        isScannerPresented = true
//    }
//    
//    func regulaTryAgainVerificationFullProcess() {
//        face.livenessResponse = nil
//        face.faceCaptureResultsReady = false
//        reader.lastGraphicResultFields = []
//        reader.lastResults = nil
//        reader.lastTextResultFields = []
//        reader.selectedScenario = "FullProcess"
//        print(reader.selectedScenario)
//        isScannerPresented.toggle()
//        isScannerPresented = true
//        showVerificationResult = false
////        reader.areResultsReady = false
//    }
//    
//    
//    func regulaResetVerificationFullProcess() {
//        face.livenessResponse = nil
//        face.faceCaptureResultsReady = false
//        face.livenessResultsReady = false
//        reader.lastGraphicResultFields = []
//        reader.lastResults = nil
//        reader.lastTextResultFields = []
//        reader.selectedScenario = "FullProcess"
//        print(reader.selectedScenario)
//        reader.areResultsReady = false
//        isScannerPresented = false
//        showVerificationResult = false
//        similarityLabel = ""
//        similarityDouble = ""
//    }
//    
//    private func regulaVerificationResponseJsonString() -> String {
//        let jsonString = documentTextFieldsResponse()
//        print("jsonString - \(jsonString ?? "")")
//        
//        let jsonStringDocType = documentTypeResponse()
//        print("jsonStringDocType - \(jsonStringDocType ?? "")")
//        let jsonStringDocStatus = documentStatusResponse()
//        print("jsonStringDocStatus - \(jsonStringDocStatus ?? "")")
//        let faceResult = "\n  {\"Face Similarity Percentage\" : \"\(similarityDouble)%\",\n  \"Face Similarity Result\" : \"\(similarityLabel.replacingOccurrences(of: "Face Similarity Result: ", with: ""))\"}"
////        let faceResult = "\n  {\"Face Similarity Percentage\" : \"\(similarityDouble)%\",\n  \"Face Similarity Result\" : \"\(similarityLabel.replacingOccurrences(of: "Face Similarity Result: ", with: ""))\", \n \"faceSDKResponseError\" : \"\(faceSDKResponseError)\"}"
////        let allJsonString = (jsonString ?? "") + (jsonStringDocType ?? "") + (jsonStringDocStatus ?? "") + " Face Similarity Percentage: \(similarityDouble)%, \(similarityLabel)"
//        let allJsonString = (jsonString ?? "") + (jsonStringDocType ?? "") + (jsonStringDocStatus ?? "") + faceResult
//        print("similarityDouble: ", similarityDouble)
//        return allJsonString
//    }
//    
//    private func documentTextFieldsResponse() -> String? {
//        
//        let dict: NSMutableDictionary = [:]
//        
//    
//        for field in reader.lastTextResultFields {
//            dict[field.fieldName] = field.value        }
//        
//        // Convert the dictionary to JSON data
//        if let data = try? JSONSerialization.data(withJSONObject: dict, options: .prettyPrinted) {
//            // Convert the data to a string
//            let jsonString = String(data: data, encoding: .utf8)
//            return jsonString
//        } else {
//            return nil
//        }
//        
//    }
//    
//    private func documentStatusResponse() -> String? {
//        guard let documentStatus = reader.lastResults?.status else {
//            return nil
//        }
//        
//        let dict: [String:Any] = [
//            "detailsOptical": [
//                "docType": documentStatus.detailsOptical.docType.rawValue,
//                "expiry": documentStatus.detailsOptical.expiry.rawValue,
//                "imageQA": documentStatus.detailsOptical.imageQA.rawValue,
//                "mrz": documentStatus.detailsOptical.mrz.rawValue,
//                "overallStatus": documentStatus.detailsOptical.overallStatus.rawValue,
//                "pagesCount": documentStatus.detailsOptical.pagesCount,
//                "security": documentStatus.detailsOptical.security.rawValue,
//                "text": documentStatus.detailsOptical.text.rawValue,
//                "vds": documentStatus.detailsOptical.vds.rawValue
//            ],
//            "detailsRFID": [
//                "aa": documentStatus.detailsRFID.aa.rawValue,
//                "bac": documentStatus.detailsRFID.bac.rawValue,
//                "ca": documentStatus.detailsRFID.ca.rawValue,
//                "overallStatus": documentStatus.detailsRFID.overallStatus.rawValue,
//                "pa": documentStatus.detailsRFID.pa.rawValue,
//                "pace": documentStatus.detailsRFID.pace.rawValue,
//                "ta": documentStatus.detailsRFID.ta.rawValue
//            ],
//            "optical": documentStatus.optical.rawValue,
//            "overallStatus": documentStatus.overallStatus.rawValue,
//            "portrait": documentStatus.portrait.rawValue,
//            "rfid": documentStatus.rfid.rawValue,
//            "stopList": documentStatus.stopList.rawValue
//        ]
//        
//        do {
//            let jsonData = try JSONSerialization.data(withJSONObject:dict,options: .prettyPrinted)
//            let jsonString = String(data: jsonData, encoding: .utf8)
//            return jsonString
//        } catch {
//            print(error.localizedDescription)
//            return nil
//        }
//    }
//    
//    private func documentTypeResponse() -> String? {
//        
//        guard let documentTypes = reader.lastResults?.documentType as? [DocumentReaderDocumentType] else {
//            return nil
//        }
//        
//        var mutableArray: [[String:Any]] = []
//        
//        for field in documentTypes {
//            var dict: [String:Any] = [:]
//            dict["FDSID"] = field.fdsid as [NSNumber]
//            dict["ICAOCode"] = field.icaoCode ?? ""
//            dict["dCountryName"] = field.dCountryName ?? ""
//            dict["dDescription"] = field.dDescription ?? ""
//            dict["dFormat"] = field.dFormat.rawValue
//            dict["dMRZ"] = field.dMRZ
//            dict["dType"] = field.dType.rawValue
//            dict["dYear"] = field.dYear ?? ""
//            dict["documentID"] = field.documentID
//            dict["isDeprecated"] = field.isDeprecated
//            dict["name"] = field.name ?? ""
//            dict["pageIndex"] = field.pageIndex
//            mutableArray.append(dict)
//        }
//        
//        do {
//            let jsonData = try JSONSerialization.data(withJSONObject:mutableArray,options: .prettyPrinted)
//            let jsonString = String(data: jsonData, encoding: .utf8)
//            return jsonString
//        } catch {
//            print(error.localizedDescription)
//            return nil
//        }
//        
//    }
//    
//    
//    private func resetWithUpdateStatus() {
//        viewModel.documentVerificationResponse = regulaVerificationResponseJsonString()
//        regulaResetVerificationFullProcess()
//        viewModel.approvalStatus = UserUpdateApprovalStatus.pending.rawValue
//        viewModel.statusReason = ""
//        viewModel.callUserUpdateApprovalStatusApi { status, message in
//                print("callUserUpdateApprovalStatusApi called from reset")
//        }
//        similarityLabel = ""
//        similarityDouble = ""
//    }
//    
//    private func verificationMessageWithStatus() -> (Bool,String,UserUpdateApprovalStatus,UserUpdateApprovalStatusReason) {
//        guard let readerResult = reader.lastResults else {
//            print("resetWithUpdateStatus called when (Document verification cancel by user. or readerResult no value)")
//            resetWithUpdateStatus()
//            print("false, Document verification cancel by user.")
//            return(false, "Document verification cancel by user.",.pending,.empty)
//        }
//        guard let faceResult = face.livenessResponse else {
//            print("resetWithUpdateStatus called when (Face verification cancel by user. or readerResult no value)")
//            resetWithUpdateStatus()
//            print("false, Face verification cancel by user")
//            return(false, "Face verification cancel by user.",.pending,.empty)
//        }
//        if readerResult.status.overallStatus == CheckResult.ok {
////            var hbFirstname = ""
////            var hbLastname = ""
////            var hbSurnameGivenName = ""
//            
//            let hbSurnameGivenName: String = reader.lastResults?.getTextFieldByType(fieldType: .ft_Surname_And_Given_Names)?.value ?? ""
//        
////            for index in 0..<reader.lastTextResultFields.count {
////                if reader.lastTextResultFields[index].fieldName == "Surname" {
////                    if reader.lastTextResultFields[index].value.isEmpty == false {
////                        hbLastname = reader.lastTextResultFields[index].value
////                    }
////                } else if reader.lastTextResultFields[index].fieldName == "Given name" {
////                    if reader.lastTextResultFields[index].value.isEmpty == false {
////                        hbFirstname = reader.lastTextResultFields[index].value
////                    }
////                } else if reader.lastTextResultFields[index].fieldName == "Surname and given names" {
////                    if reader.lastTextResultFields[index].value.isEmpty == false {
////                        hbSurnameGivenName = reader.lastTextResultFields[index].value
////                    }
////                }
////            }
//            
////            return self)
//
////             let firstName =    Prefs.shared.isFirstName.trimmingCharacters(in: .whitespacesAndNewlines)
////             let lastName =    Prefs.shared.isLastName.trimmingCharacters(in: .whitespacesAndNewlines)
////            
////            
////             
////            var sidhaName = firstName + lastName
////            var puthaName = lastName + firstName
////            let surNameHb = hbSurnameGivenName.lowercased()
////            let completeNamePutha = (hbSurnameGivenName.reversed() as? String)?.lowercased()
////            
////            let sidhaNameWithoutSpace = sidhaName.replacingOccurrences(of: " ", with: "").lowercased()
////            let puthaNameWithoutSpace = puthaName.replacingOccurrences(of: " ", with: "").lowercased()
////            let completeNameSidhaWithoutSpace = surNameHb.replacingOccurrences(of: " ", with: "").lowercased()
////            let completeNamePuthaWithoutSpace = completeNamePutha?.replacingOccurrences(of: " ", with: "").lowercased()
////
////            if completeNameSidhaWithoutSpace == sidhaNameWithoutSpace || completeNameSidhaWithoutSpace == completeNamePutha
//            
//            
//            
//            let fname = Prefs.shared.isFirstName.replacingOccurrences(of: " ", with: "").lowercased()
//            let lname = Prefs.shared.isLastName.replacingOccurrences(of: " ", with: "").lowercased()
//            
////            let docfname = hbFirstname.replacingOccurrences(of: " ", with: "").lowercased()
////            let doclname = hbLastname.replacingOccurrences(of: " ", with: "").lowercased()
//            
////            let docFullNameWithOutSpace = docfname + doclname
//            let userFullNameWithOutSpace = fname + lname
//            let docFullSurnameGivenNameWithOutSpace = hbSurnameGivenName.replacingOccurrences(of: " ", with: "").lowercased()
//           
////            print("docFullNameWithOutSpace: ",docFullNameWithOutSpace)
//            print("userFullNameWithOutSpace: ",userFullNameWithOutSpace)
//            print("docFullSurnameGivenNameWithOutSpace: ",docFullSurnameGivenNameWithOutSpace)
//            
//            
////            if docFullNameWithOutSpace == userFullNameWithOutSpace { //this nested if else use for only test
////                print("first last name match")
////            } else if docFullSurnameGivenNameWithOutSpace == userFullNameWithOutSpace {
////                print("full first last name match")
////            } else if docFullSurnameGivenNameWithOutSpace == (lname + fname) {
////                print("full last first name match")
////            }
////            
//            let set1 = Set(userFullNameWithOutSpace.lowercased())
//            let set2 = Set(docFullSurnameGivenNameWithOutSpace.lowercased())
//            if set2.isSubset(of: set1) && userFullNameWithOutSpace.lowercased().count == docFullSurnameGivenNameWithOutSpace.lowercased().count {
//                print("Condition met")
//            } else {
//                print("Condition not met")
//            }
//            
//            
////            if docFullNameWithOutSpace == userFullNameWithOutSpace || docFullSurnameGivenNameWithOutSpace == userFullNameWithOutSpace || docFullSurnameGivenNameWithOutSpace == (lname + fname) {
//            if set2.isSubset(of: set1) && userFullNameWithOutSpace.lowercased().count == docFullSurnameGivenNameWithOutSpace.lowercased().count {
//                if faceResult.liveness == LivenessStatus.passed {
//                    //                return(true, "Document Verification passed")
//                    print("similarityDouble \(Double(similarityDouble) ?? 0)")
//                    if (Double(similarityDouble) ?? 0) > 75 {
//                        //                    return(true, "Verification Successfully")
//                        print("true, Verification Successfully")
//                        return(true, LocalizedText.verified.localized(),.approved, .verified)
//                    } else {
//                        print("face similarity,",similarityDouble)
//                        //                    return(false, "Face Negative comparison result")
//                        print("false, Face Negative comparison result")
//                        return(false, LocalizedText.regula_face_could_not_be_verified.localized(),.rejected, .face_could_not_be_verified)
//                    }
//                } else {
//                    print("false, Face The liveness check result is unknown")
//                    return(false, LocalizedText.regula_face_could_not_be_verified.localized(),.rejected, .face_could_not_be_verified)
//                }
//            } else {
////                return(false, "Face The liveness check result is unknown")
//                print("false, name not matched with document")
//                return(false, LocalizedText.regula_user_and_document_do_not_match.localized(),.rejected, .user_and_document_do_not_match)
//            }
//        } else if readerResult.status.overallStatus == CheckResult.wasNotDone {
////            return(false, "Document Verification failed")
//            print("false, Document Verification failed, not scan correctly")
//            return(false, LocalizedText.regula_document_could_not_be_verified.localized(),.rejected, .document_could_not_be_verified)
//        } else if readerResult.status.overallStatus == CheckResult.error {
////            return(false, "Document Comparison result unknown")
//            print("false, Document Comparison result unknown")
//            return(false, LocalizedText.regula_document_could_not_be_verified.localized(),.rejected, .document_could_not_be_verified)
//        } else {
////            return(false, "Verification result unknown")
//            print("false, Verification result unknown")
//            return(false, LocalizedText.regula_document_could_not_be_verified.localized(),.rejected, .document_could_not_be_verified)
//        }
//    }
//    
//    //Face Comparision function
//    private func detectAllOptionValueFor(position: Position) -> Bool {
//        switch position {
//        case .first:
//            return true
//        case .second:
//            return true
//        }
//    }
//    
// 
//    
//    private func handleMatchButtonPress() {
//        
//        for field in 0..<(reader.lastGraphicResultFields.count) {
//            print("key name: \(reader.lastGraphicResultFields[field].fieldName)")
//            print("key value: \(reader.lastGraphicResultFields[field].value)")
//        }
//        
//        
////        guard let firstPickedImage = reader.lastGraphicResultFields.filter({ $0.fieldName == "Portrait"}).last?.value else { //"Document image", "Portrait"
////            print("firstPickedImage not found in doc reader")
////            similarityLabel = "Image not detect"
////            similarityDouble = "0"
////            showVerificationResult = true
////            return
////        }
//        
//        var pickedImage: UIImage? = nil
////        var selectedPickedImage: Int = 0
//        
////        if let portrait = reader.lastGraphicResultFields.filter({ $0.fieldName == "Ghost portrait"}).last?.value {
////            pickedImage = portrait
////            print("Ghost portrait image fetched")
////        }
//        
////        if let portrait = reader.lastGraphicResultFields.filter({ $0.fieldName == "Portrait"}).last?.value {
//        
//        if let documentImage = reader.lastResults?.getGraphicFieldImageByType(fieldType: .gf_DocumentImage) {
//            let aspectRatio = documentImage.size.width / documentImage.size.height
//            let newWidth = CGFloat(480 * aspectRatio)
//            let size = CGSize(width: newWidth, height: 480)
//            let renderer = UIGraphicsImageRenderer(size: size)
//            let scaledImage = renderer.image { _ in
//                documentImage.draw(in: CGRect(origin: .zero, size: size))
//            }
//            let uiImage = UIImage(cgImage: scaledImage.cgImage!)
//            pickedImage = uiImage
//            print("portrait image fetched")
//        }
//        
////        if let portrait = reader.lastResults?.getGraphicFieldByType(fieldType: .gf_Portrait) as? UIImage {
////            pickedImage = portrait
////            selectedPickedImage = 0
////            print("portrait image fetched")
////        } else
////        if let documentImage = reader.lastResults?.getGraphicFieldByType(fieldType: .gf_DocumentImage) as? UIImage {
////            pickedImage = documentImage
////            selectedPickedImage = 1
////            print("documentImage fetched")
////        }
////        else if let documentImage = reader.lastGraphicResultFields.filter({ $0.fieldName == "Document image"}).last?.value {
////            pickedImage = documentImage
////            selectedPickedImage = 1
////            print("document image fetched")
////        }
//        
//        guard let firstPickedImage = pickedImage else {
//            print("firstPickedImage not found in doc reader")
//            similarityLabel = ""//"iOS: Face not detected on image."
//            similarityDouble = "0"
//            showVerificationResult = true
//            return
//        }
//        
//        
//        guard let livenessResponse = face.livenessResponse else {
//            print("livenessResponse image false")
//            print("resetWithUpdateStatus called when (livenessResponse image false. or readerResult no value)")
//            self.resetWithUpdateStatus()
//            return
//        }
//        guard let secondPickedImage = livenessResponse.image else {
//            print("secondPickedImage livenessResponse image not found")
//            print("resetWithUpdateStatus called when (livenessResponse image not found. or readerResult no value)")
//            self.resetWithUpdateStatus()
//            return
//        }
//        
//      let firstImage = MatchFacesImage(image: firstPickedImage,
//                                       imageType: .documentWithLive, //selectedPickedImage == 0 ? .RFID : .documentWithLive, //.documentWithLive,
//                                       detectAll: true)//detectAllOptionValueFor(position: .first))
//      let secondImage = MatchFacesImage(image: secondPickedImage,
//                                        imageType: .live,
//                                        detectAll: true)//detectAllOptionValueFor(position: .second))
//        
//        print("firstImage of doc: \(firstImage)")
//        print("secondImage of face \(secondImage)")
//      let request = MatchFacesRequest(images: [firstImage, secondImage])
//        print("request of compare: \(request)")
//
//      let outputImageParams = OutputImageParams()
//      outputImageParams.crop = .init(type: .ratio3x4)
//      outputImageParams.backgroundColor = .white
//      request.outputImageParams = outputImageParams
//
//      similarityLabel = "Processing..."
//        similarityDouble = ""
////      matchFacesButton.isEnabled = false
////      clearButton.isEnabled = false
//        matchedFaceApiCount += 1
//        print("called face match api count: \(matchedFaceApiCount)")
//      FaceSDK.service.matchFaces(request, completion: { [self](response: MatchFacesResponse) in
////          self?.matchFacesButton.isEnabled = true
////          self?.clearButton.isEnabled = true
//          print("response of facesdk: \(response)")
//          print("response of facesdk results: \(response.results)")
//          self.handleMatchFacesResponse(response: response)
////          let path = DocReader.shared.processParams.sessionLogFolder
////          print("Path: \(path ?? "nil")")
////          if let fileURL = path {
////              print("fileURL: \(fileURL)")
////              let folder = URL(fileURLWithPath: fileURL)
////              exportLogs(from: folder, to: destinationURL)
////          }
//      })
//    }
//    
////    private func exportLogs(from location: URL, to destinationURL: URL) {
////        do {
////            // Move the downloaded file to the desired destination
////            try FileManager.default.moveItem(at: location, to: destinationURL)
////        } catch {
////            print("failed to export")
////        }
////    }
//    
//    private func handleMatchButtonPressGhostToPortrait() {
//        
//        for field in 0..<(reader.lastGraphicResultFields.count) {
//            print("key name: \(reader.lastGraphicResultFields[field].fieldName)")
//            print("key value: \(reader.lastGraphicResultFields[field].value)")
//        }
//        
//        
//        guard let portrait = reader.lastGraphicResultFields.filter({ $0.fieldName == "Portrait"}).last?.value else {
//            print("portrait not found in doc reader")
//            similarityLabel = "iOS: Portrait not detected on document image."
//            similarityDouble = "0"
//            showVerificationResult = true
//            return
//        }
//        print("Ghost portrait image fetched")
//        
//        guard let ghostportrait = reader.lastGraphicResultFields.filter({ $0.fieldName == "Ghost portrait"}).last?.value else {
//            print("portrait not found in doc reader")
//            similarityLabel = "iOS: Ghost portrait not detected on document image."
//            similarityDouble = "0"
//            showVerificationResult = true
//            return
//        }
//        print("portrait image fetched")
//        
//      let firstImage = MatchFacesImage(image: portrait,
//                                       imageType: .RFID,
//                                       detectAll: true)//detectAllOptionValueFor(position: .first))
//      let secondImage = MatchFacesImage(image: ghostportrait,
//                                        imageType: .ghostPortrait,
//                                        detectAll: true)//detectAllOptionValueFor(position: .second))
//        
//        print("firstImage of doc: \(firstImage)")
//        print("secondImage of face \(secondImage)")
//      let request = MatchFacesRequest(images: [firstImage, secondImage])
//        print("request of compare: \(request)")
//
//      let outputImageParams = OutputImageParams()
//      outputImageParams.crop = .init(type: .ratio3x4)
//      outputImageParams.backgroundColor = .white
//      request.outputImageParams = outputImageParams
//
//      similarityLabel = "Processing..."
//        similarityDouble = ""
////      matchFacesButton.isEnabled = false
////      clearButton.isEnabled = false
//        print("called face match api count: \(matchedFaceApiCount)")
//      FaceSDK.service.matchFaces(request, completion: { [self](response: MatchFacesResponse) in
////          self?.matchFacesButton.isEnabled = true
////          self?.clearButton.isEnabled = true
//          print("response of facesdk: \(response)")
//          print("response of facesdk results: \(response.results)")
//          self.handleMatchFacesResponseGhostPortrait(response: response)
//      })
//    }
//    
//    
//    private func handleMatchFacesResponseGhostPortrait(response: MatchFacesResponse) {
//
//        let resultsimilarity = response.results.first?.similarity?.doubleValue ?? 0.0
//        let actualPercantage = calculatePercentage(value: resultsimilarity)
//        
//        similarityLabel = "Face Similarity Result: \(actualPercantage)"
//        similarityDouble = actualPercantage
//        
//        print("similarity facesdk: \(String(describing: response.results.first?.similarity))")
//        print("similarity actualPercantage: \(actualPercantage)")
//        print("similarity actualPercantage to Double: \(Double(actualPercantage) ?? 0.0)")
//        
//        if let error = response.error {
//            print("Face Similarity Result: \(error.localizedDescription)")
////            faceSDKResponseError = error.localizedDescription
//            if similarityDouble.isEmpty {
//                self.similarityLabel = "Face Similarity Result: \(error.localizedDescription)"
//                self.similarityDouble = "0%"
//            }
////            self.lastDetections = []
//            showVerificationResult = true
//            return
//        } else {
//            showVerificationResult = true
//        }
//        
//    }
//    
//    
//    private func handleMatchFacesResponse(response: MatchFacesResponse) {
////        if let error = response.error {
////            self.similarityLabel = "Face Similarity Result: \(error.localizedDescription)"
////            self.similarityDouble = 0.0
//////            self.lastDetections = []
////            showVerificationResult = true
////            return
////        }
//
//        print("response.results count: ",response.results.count)
//        print("response.results: ",response.results)
//        
//      
//        
//        
////        if let firstPair = response.results.first {
////            print("firstPair: ",firstPair)
////            let similarityValue = firstPair.similarity?.doubleValue ?? 0.0
////            let similarityRounded = (similarityValue * 100 * 100).rounded() / 100
////            similarityLabel = "Face Similarity Result: \(similarityRounded)%"
////            similarityDouble = similarityRounded
//////            showVerificationResult = true
////        } else {
//////            similarityLabel = "Similarity: no matched pair found"
////            similarityLabel = "Face Similarity Result: no matched pair found"
////            similarityDouble = 0.0
//////            showVerificationResult = true
////        }
////        
//////        lastDetections = response.detections
////        
//        let resultsimilarity = response.results.first?.similarity?.doubleValue ?? 0.0
//        let actualPercantage = calculatePercentage(value: resultsimilarity)
//        
//        similarityLabel = "Face Similarity Result: \(actualPercantage)"
//        similarityDouble = actualPercantage
//        
//        print("similarity facesdk: \(String(describing: response.results.first?.similarity))")
//        print("similarity actualPercantage: \(actualPercantage)")
//        print("similarity actualPercantage to Double: \(Double(actualPercantage) ?? 0.0)")
//        
//        if let error = response.error {
//            print("Face Similarity Result: \(error.localizedDescription)")
////            faceSDKResponseError = error.localizedDescription
//            if similarityDouble.isEmpty || similarityDouble == "0.00" {
//                self.similarityLabel = "Face Similarity Result: \(error.localizedDescription)"
//                self.similarityDouble = "0%"
//            }
////            self.lastDetections = []
//            showVerificationResult = true
//            return
//        } else {
//            showVerificationResult = true
//        }
//        
//    }
//    
//    func calculatePercentage(value: Double) -> String {
//        let percentage = value * 100
//        return String(format: "%.2f", percentage)
//        // Format to 3 decimal places
//    }
//}
//
//#Preview {
//    RegulaFullProcessing(reader: ReaderFacade(), face: FaceFacadee())
//}
