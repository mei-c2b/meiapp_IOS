////
////  ReaderFacade.swift
////  DocReader-SUI-Sample
////
////  Created by Serge Rylko on 13.09.22.
////
//
//import Foundation
//import Combine
//
//import UIKit
//import PhotosUI
//
//class ReaderFacade: ObservableObject {
//    
//    @Published
//    var isInitialized: Bool = false
//    
////    @Published
////    var isInitializedError: String = ""
//    
//    @Published
//    var isProcessing: Bool = false
//    
//    @Published
//    var downloadProgress: Int = 0
//    
//    @Published
//    var areResultsReady: Bool = false
//    
//    @Published
//    var lastResults: DocumentReaderResults?
//    
//    @Published
//    var lastTextResultFields: [DocumentReaderTextField] = []
//    
//    @Published
//    var lastGraphicResultFields: [DocumentReaderGraphicField] = []
//    
//    @Published
//    var selectedScenario: String = ""
//    
//    @Published
//    var availableScenarios: [String] = []
//    
//    private var picker: RegulaImagePicker?
//    private var pickerDelegate: PickerDelegate?
//   
//    private var cancellables: Set<AnyCancellable> = .init()
//    
//    init() {
//        start()
//    }
//    
//    deinit {
//        DocReader.shared.deinitializeReader()
//    }
//    
//    func updateDB() {
//        DocReader.shared.prepareDatabase(databaseID: "Full", progressHandler: { (progress) in
//            print(progress) // progress block
//        }, completion: { (success, error) in
//            if success {
//                print(success) // Success state
//            } else {
//                print(error as Any) // Error status
//            }
//        })
//    }
//    
//    func start() {
////        let regulalicense = "demo_regula.license"//"production_regula.license"
////        var regulalicense = "regula.license"
////        if ServerURL.constantKey == .production {
////            regulalicense = "production_regula.license"
////        } else {
////            regulalicense = "regula.license"
////        }
////        isInitializedError = ""
//        guard
//            let dataPath = Bundle.main.path(forResource: "regula.license", ofType: nil),
////            let dataPath = Bundle.main.path(forResource: regulalicense, ofType: nil),
//            let data = try? Data(contentsOf: URL(fileURLWithPath: dataPath))
//        else {
////            isInitializedError = "error: regula.license path not found!"
//            return
//        }
//        let config = DocReader.Config(license: data)
//        DocReader.shared.processParams.selectLongestNames = true // new added
//        DocReader.shared.processParams.debugSaveLogs = false
////        DocReader.shared.processParams.debugSaveCroppedImages = true
//        DocReader.shared.processParams.multipageProcessing = true
//        DocReader.shared.processParams.timeout = 50.0
//        DocReader.shared.processParams.timeoutFromFirstDetect = 5
//        DocReader.shared.processParams.timeoutFromFirstDocType = 5
//        DocReader.shared.customization.tintColor = UIColor(MeiColor.red)
////        DocReader.shared.functionality.captureMode = CaptureMode.captureVideo
//        DocReader.shared.customization.activityIndicatorColor = UIColor(MeiColor.red)
////        DocReader.shared.processParams.doublePageSpread = true
////        DocReader.shared.customization.showHelpAnimation = true
//        DocReader.shared.customization.activityIndicatorColor = UIColor(MeiColor.red)
//        DocReader.shared.functionality.showSkipNextPageButton = true
//        DocReader.shared.customization.multipageButtonBackgroundColor = UIColor(MeiColor.red)
//        DocReader.shared.customization.showResultStatusMessages = true
////        DocReader.shared.customization.resultStatusTextFont = UIFont.italicSystemFont(ofSize: 14)
//        DocReader.shared.customization.resultStatusTextColor = .white
//        DocReader.shared.customization.resultStatusBackgroundColor = UIColor.red
//        DocReader.shared.customization.showNextPageAnimation = true
////        DocReader.shared.customization.multipageAnimationFrontImage = UIImage(named: "icon_send")
////        DocReader.shared.customization.multipageAnimationFrontImageContentMode = UIView.ContentMode.scaleAspectFit
////        DocReader.shared.customization.multipageAnimationBackImageContentMode = UIView.ContentMode.scaleAspectFit
////        DocReader.shared.customization.nextPageAnimationStartDelay = 1500.0
////        DocReader.shared.customization.nextPageAnimationEndDelay = 1000.0
//        
//  
////        DocReader.shared.processParams.useFaceApi = true
//
//        DocReader.shared.initializeReader(config: config)
//            .replaceError(with: false)
//            .assign(to: &$isInitialized)
//        
////        DocReader.shared.functionality.captureMode = .auto
//        DocReader.shared.functionality.showCaptureButton = true
//        
//        
//        
//        // Setup the scanning settings (optional, configure as needed)
//        
//            
////        DocReader.shared.keyWindow?.bounds
//    
//        DocReader.shared.localizationHandler = { localizationKey in
//            // This will look up localization in `CustomLocalization.strings`.
////            let tableName = Utility().localizationTableName()
//            let result = NSLocalizedString(localizationKey, tableName: "CustomLocalization", comment: "")
////            let result = NSLocalizedString(localizationKey, comment: "")
//            print("localizationKey: ",localizationKey)
//            
//            
//            // Localization found in CustomLocalization.
//            if localizationKey == "strKeepDeviceStill" {
//                return LocalizedText.regula_strKeepDeviceStill.localized()
//            } else if localizationKey == "strLookingDocument" {
//                return LocalizedText.regula_strLookingDocument.localized()
//            } else if localizationKey == "strGlaresOnDocument" {
//                return LocalizedText.regula_strGlaresOnDocument.localized()
//            } else if localizationKey == "strProcessingDocument" {
//                return LocalizedText.regula_strProcessingDocument.localized()
////            } else if localizationKey == "strDocumentTooSmall" {
////                return LocalizedText.regula_strDocumentTooSmall.localized()
//            } else if localizationKey == "strPresentNextPage" {
//                return LocalizedText.regula_strPresentNextPage.localized()
//            } else if localizationKey == "strPlaceDocumentInFrame" {
//                return LocalizedText.regula_strPlaceDocumentInFrame.localized()
//            } else if result != localizationKey {
//                return result
//            }
//            
////        localizationKey:  strAccessibilityCameraButton
////        localizationKey:  strAccessibilityCloseButton
////        localizationKey:  strAccessibilityTorchButton
////        localizationKey:  strCameraUnavailable
////        localizationKey:  strPrepareCamera
//
//
//
//
////            strFieldTypeDocumentImage
////            strVisibleLight
//            
//            //        localizationKey:  strPresentNextPage
//            //        localizationKey:  strDocumentTooSmall
//            //        localizationKey:  strProcessingDocument
//            //        localizationKey:  strLookingDocument
//            //        localizationKey:  strKeepDeviceStill
//            //        localizationKey:  strGlaresOnDocument
//     
//            
//            
////            if result != localizationKey {
////                return result
////            }
//
//            // By returning nil we fallback to the default localization provided by SDK.
//            return nil
//        }
//        
//        $lastResults
//            .compactMap { $0?.textResult.fields }
//            .assign(to: &$lastTextResultFields)
//        
//        $lastResults
//            .compactMap { $0?.graphicResult.fields }
//            .assign(to: &$lastGraphicResultFields)
//        
//        $lastResults
//            .compactMap { $0 != nil }
//            .assign(to: &$areResultsReady)
//        
//        $isInitialized
//            .filter({ $0 == true && self.selectedScenario.isEmpty })
//            .sink { [unowned self] _ in
//                self.availableScenarios = DocReader.shared.availableScenarios.map { $0.identifier }
//                self.selectedScenario = DocReader.shared.availableScenarios.first?.identifier ?? ""
//            }.store(in: &cancellables)
//        
//        $selectedScenario
//            .filter({ $0.isEmpty == false })
//            .sink { scenario in
//                DocReader.shared.processParams.scenario = scenario
//            }.store(in: &cancellables)
//    }
//    
//    func getCameraController() -> UIViewController {
//        let prepared = prepareCameraController()
//        prepared.results
//            .sink { _ in
//            } receiveValue: { [unowned self] results in
//                debugPrint(results)
//                self.lastResults = results
//            }.store(in: &cancellables)
//        return prepared.controller
//    }
//    
//    func getGalleryController() -> UIViewController {
//        let prepared = preparePickerController()
//        prepared.results
//            .sink { _ in
//            } receiveValue: { [unowned self] results in
//                debugPrint(results)
//                self.lastResults = results
//            }.store(in: &cancellables)
//        return prepared.controller
//    }
//    
//    private func prepareCameraController() -> (controller: UIViewController,
//                                               results: AnyPublisher<DocumentReaderResults, Error>) {
//        var controller: UIViewController?
//        let dismiss = {
//            DocReader.shared.stopScanner()
//            controller?.dismiss(animated: true)
//        }
//        
//        let future = Future<(DocumentReaderResults), Error> { promise in
//            
//            controller = DocReader.shared.prepareCameraViewController { action, result, error in
//                switch action {
//                case .complete:
//                    debugPrint(result!)
//                    print("result?.status overallStatus :", result?.status.overallStatus as Any)
//                    print("result?.status overallStatus success :", result?.status.overallStatus == CheckResult.ok)
//                    promise(.success(result!))
//                    dismiss()
//                case .error:
//                    promise(.failure(error!))
//                    dismiss()
//                case .processTimeout:
//                    print("Timeout reached")
//                    promise(.success(result!))
//                    dismiss()
//                default:
//                    break
//                }
//            }
//            
//        }.eraseToAnyPublisher()
//        
//        return (controller ?? UIViewController(), future)
//    }
//
//    private func preparePickerController() -> (controller: UIViewController,
//                                               results: AnyPublisher<DocumentReaderResults, Error>) {
//        let pickerImage = PassthroughSubject<UIImage, Never>()
//        let results = pickerImage
//            .flatMap { self.recognize(image: $0) }
//            .eraseToAnyPublisher()
//        
//        let pickerDelegate = PickerDelegate(imagePublisher: pickerImage)
//        let picker = RegulaImagePicker(delegate: pickerDelegate)
//        self.picker = picker
//        self.pickerDelegate = pickerDelegate
//        
//        return (picker.controller, results)
//    }
//    
//    private func recognize(image: UIImage) -> AnyPublisher<DocumentReaderResults, Error> {
//        isProcessing = true
//        let config = DocReader.RecognizeConfig(scenario: selectedScenario)
//        config.image = image
//        
//        let recognize = DocReader.shared
//            .recognize(config: config)
//            .mapError { error in
//                self.isProcessing = false
//                return error
//            }
//            .map {
//                self.isProcessing = false
//                return $0
//            }
//            .eraseToAnyPublisher()
//
//        return recognize
//    }
//}
