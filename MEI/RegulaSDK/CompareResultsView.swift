////
////  CompareResultsView.swift
////  RegulaDocumentReaderSwiftUI
////
////  Created by Visions  IOS on 31/01/25.
////
//
//import SwiftUI
//import FaceSDK
//import UIKit
//import DocumentReader
//
//
//struct CompareResultsView: View {
//    
//    private enum Position {
//        case first
//        case second
//    }
//    
//    let reader: ReaderFacade
//    
//    let face: FaceFacadee
//    
//    @State
//    private var pageIndex = 0
//    @Environment(\.dismiss) var dismiss
//    
//    @State private var similarityLabel: String = ""
//    @State private var similarityDouble: Double = 0.0
//    
////    private var selectedFirstImageType: ImageType? {
////        didSet { updateImageTypeTitle(position: .first) }
////    }
////    private var selectedSecondImageType: ImageType? {
////        didSet { updateImageTypeTitle(position: .second) }
////    }
//    
//    
//    var body: some View {
//        VStack {
//            Picker("Results Page", selection: $pageIndex) {
//                Text("Text").tag(0)
//                Text("Graphics").tag(1)
//                Text("Comparison").tag(2)
//            }
//            .pickerStyle(SegmentedPickerStyle())
//            
//            if pageIndex == 0 {
//                List(reader.lastTextResultFields, id: \.fieldName) { field in
//                    HStack {
//                        Text(field.fieldName + ":").fontWeight(.light).foregroundColor(Color.secondary)
//                        Text(field.values.first?.value ?? "").fontWeight(.light).foregroundColor(Color.primary)
//                    }
//                }
//            } else if pageIndex == 1 {
//                GeometryReader { geo in
//                    List(reader.lastGraphicResultFields, id: \.hash) { field in
//                        VStack {
//                            Text(field.fieldName)
//                                .fontWeight(.light)
//                                .foregroundColor(Color.secondary)
//                            Image(uiImage: field.value)
//                                .resizable()
//                                .scaledToFit()
//                                .frame(width: geo.size.width)
//                        }
//                    }
//                }
//            } else {
//                
//                VStack(alignment: .leading, spacing: 10.0) {
//                    HStack {
//                        Text("Face Detection")
//                            .font(.subheadline)
//                        Spacer()
//                        if face.livenessResponse?.liveness == .passed {
//                            Text("Liveness status: PASSED")
//                                .font(.caption)
//                        } else {
//                            Text("Liveness status: FAILED")
//                                .font(.caption)
//                        }
//                    }
//                    Text("Portrait comparison")
//                        .font(.subheadline)
//                    HStack {
//                        Text("Visual vs. Live")
//                            .font(.subheadline)
//                        Spacer()
//                        if similarityDouble > 98 {
//                            Text("status: PASSED")
//                                .font(.caption)
//                        } else {
//                            Text("status: FAILED")
//                                .font(.caption)
//                        }
//                    }
//                    if let image = face.livenessResponse?.image {
//                        
//                        HStack{
//                            Text("Image")
//                                .font(.caption)
//                                .frame(width: 80)
//                            Image(uiImage: image)
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .padding(32)
//                        }
//                        .frame(height: 160)
//                    } else {
//                        Text("No Image")
//                            .font(.caption)
//                    }
//                    
//                    if  let reference = (reader.lastGraphicResultFields.first?.fieldName ?? "") == "Portrait" ? reader.lastGraphicResultFields.first?.value : nil { // "Portrait" //Document image
//                        HStack{
//                            Text("Reference")
//                                .font(.caption)
//                                .frame(width: 80)
//                            Image(uiImage: reference)
//                                .resizable()
//                                .aspectRatio(contentMode: .fit)
//                                .padding(32)
//                        }
//                        .frame(height: 160)
//                    } else {
//                        Text("No Image")
//                            .font(.caption)
//                    }
//                    Text(similarityLabel)
//                        .font(.caption)
//                    
//                    HStack {
//                        Text("Document Status")
//                            .font(.subheadline)
//                        Spacer()
//                        if reader.lastResults?.status.overallStatus == CheckResult.ok {
//                            Text("Status: ok")
//                                .font(.caption)
//                        } else if reader.lastResults?.status.overallStatus == CheckResult.wasNotDone {
//                                Text("Status: wasNotDone")
//                                    .font(.caption)
//                        } else {
//                            Text("Status: error")
//                                .font(.caption)
//                        }
//                    }
//                    Spacer()
//                }
//                .padding()
//                
//               
//            }
////            Button("Debug App") {
////                print("Debug App")
////                handleMatchButtonPress()
////                
//////                (lldb) po ((result as! RGLDocumentReaderResults).graphicResult.fields as! [RGLDocumentReaderGraphicField])[0].fieldName
//////                "Portrait"
//////                (lldb) po ((result as! RGLDocumentReaderResults).graphicResult.fields as! [RGLDocumentReaderGraphicField])[1].fieldName
//////                "Signature"
//////                (lldb) po ((result as! RGLDocumentReaderResults).graphicResult.fields as! [RGLDocumentReaderGraphicField])[2].fieldName
//////                "Document image"
//////                (lldb) po ((result as! RGLDocumentReaderResults).graphicResult.fields as! [RGLDocumentReaderGraphicField])[3].fieldName
//////                "Ghost portrait"
////                
//////                (lldb) po ((result as! RGLDocumentReaderResults).documentType as! [RGLDocumentReaderDocumentType])[0].dCountryName
//////                ▿ Optional<String>
//////                  - some : "Switzerland"
//////                (lldb) po ((result as! RGLDocumentReaderResults).documentType as! [RGLDocumentReaderDocumentType])[0].dDescription
//////                ▿ Optional<String>
//////                  - some : "Identity Card"
//////                (lldb) po ((result as! RGLDocumentReaderResults).documentType as! [RGLDocumentReaderDocumentType])[0].documentID
//////                1416598337
//////                (lldb) po ((result as! RGLDocumentReaderResults).documentType as! [RGLDocumentReaderDocumentType])[0].icaoCode
//////                ▿ Optional<String>
//////                  - some : "CHE"
////                
//////                (lldb) po response
//////                <RFSLivenessResponse: 0x3014445c0, {
//////                    error = "";
//////                    image = "<UIImage:0x303a7d710 anonymous {720, 1280} renderingMode=automatic(original)>";
//////                    liveness = 0;
//////                    tag = "980d6fb0-081a-4082-88da-fee45efd2ba2";
//////                    transactionId = "34bba875-9843-483c-9e42-7c50a2537641";
//////                }>
//////                (lldb) po response.estimatedAge
//////                ▿ Optional<NSNumber>
//////                  - some : 25
////                
////            }
//            Button("Back to home") {
//                face.livenessResponse = nil
//                face.faceCaptureResultsReady = false
//                reader.areResultsReady = false
//                reader.lastTextResultFields = []
//                reader.lastGraphicResultFields = []
//                dismiss()
//            }
//            .padding(10)
//            .background(Color.accentColor)
//            .foregroundColor(.white)
//            .cornerRadius(8)
//        }
//        .onAppear {
//            handleMatchButtonPress()
//        }
//    }
//    
//    private func detectAllOptionValueFor(position: Position) -> Bool {
//        switch position {
//        case .first:
//            return true
//        case .second:
//            return true
//        }
//    }
//    
//    private func handleMatchButtonPress() {
//        guard let firstPickedImage = reader.lastGraphicResultFields.filter({ $0.fieldName == "Portrait"}).last?.value else { //"Document image"
//            return
//        }
//        
//        guard let livenessResponse = face.livenessResponse else {
//            return
//        }
//        guard let secondPickedImage = livenessResponse.image else {
//            return
//        }
//        
//      let firstImage = MatchFacesImage(image: firstPickedImage,
//                                       imageType: .documentWithLive,
//                                       detectAll: detectAllOptionValueFor(position: .first))
//      let secondImage = MatchFacesImage(image: secondPickedImage,
//                                        imageType: .live,
//                                        detectAll: detectAllOptionValueFor(position: .second))
//
//      let request = MatchFacesRequest(images: [firstImage, secondImage])
//
//      let outputImageParams = OutputImageParams()
//      outputImageParams.crop = .init(type: .ratio3x4)
//      outputImageParams.backgroundColor = .white
//      request.outputImageParams = outputImageParams
//
//      similarityLabel = "Processing..."
//        similarityDouble = 0.0
////      matchFacesButton.isEnabled = false
////      clearButton.isEnabled = false
//
//      FaceSDK.service.matchFaces(request, completion: { [self](response: MatchFacesResponse) in
////          self?.matchFacesButton.isEnabled = true
////          self?.clearButton.isEnabled = true
//
//          self.handleMatchFacesResponse(response: response)
//      })
//    }
//    
//    private func handleMatchFacesResponse(response: MatchFacesResponse) {
//        if let error = response.error {
//            self.similarityLabel = "Error: \(error.localizedDescription)"
//            self.similarityDouble = 0.0
////            self.lastDetections = []
//            return
//        }
//
//        if let firstPair = response.results.first {
//            let similarityValue = firstPair.similarity?.doubleValue ?? 0.0
//            let similarityRounded = (similarityValue * 100 * 100).rounded() / 100
//            similarityLabel = "Similarity: \(similarityRounded)%"
//            similarityDouble = similarityRounded
//        } else {
//            similarityLabel = "Similarity: no matched pair found"
//            similarityDouble = 0.0
//        }
////        lastDetections = response.detections
//    }
//}
//
//#Preview {
//    CompareResultsView(reader: ReaderFacade(), face: FaceFacadee())
//}
