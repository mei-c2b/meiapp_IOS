//
//  FaceFacade.swift
//  FaceSwiftUI-sample
//
//  Created by Dmitry Evglevsky on 28.02.23.
//

import Foundation
import Combine
import FaceSDK

class FaceFacadee: ObservableObject {
    @Published
    var isInitialized: Bool = false
    
    @Published
    var livenessResponse: LivenessResponse?
    @Published
    var livenessResultsReady: Bool = false
    
    @Published
    var faceCaptureResponse: FaceCaptureResponse?
    @Published
    var faceCaptureResultsReady: Bool = false
    
    private var cancellables: Set<AnyCancellable> = .init()
    
    init() {
        setup()
    }
//    
//    deinit {
//        FaceSDK.service.deinitialize()
//    }
    
    func setup() {
        FaceSDK.service.initializeFace().sink { [unowned self] completion in
            switch completion {
            case .finished:
                self.isInitialized = true
                self.customizationUIConfiguration()
            case .failure(let error):
                print(error.localizedDescription)
                if error.localizedDescription.contains("Core already running.") {
                    self.isInitialized = true
                }
            }
        } receiveValue: { _ in
            
        }.store(in: &cancellables)
        
        $faceCaptureResponse
            .compactMap { $0 != nil }
            .assign(to: &$faceCaptureResultsReady)
        
        $livenessResponse
            .compactMap { $0 != nil }
            .assign(to: &$livenessResultsReady)
    }
    
    func showFaceCapture() {
        guard let presenter = UIApplication.shared.rootViewController else {
            return
        }
        
        FaceSDK.service.presentFaceCaptureViewController(from: presenter, animated: true) { response in
            self.faceCaptureResponse = response
        }
    }
    
    func showLiveness() {
        guard let presenter = UIApplication.shared.rootViewController else {
            return
        }
        
        // Apply some configuration
        let configuration = LivenessConfiguration {
            $0.attemptsCount = 2
//            $0.stepSkippingMask = [.onboarding, .success]
            $0.stepSkippingMask = [.success]
        }
        
        FaceSDK.service.startLiveness(from: presenter, animated: false, configuration: configuration) { response in
            self.livenessResponse = response
        }
    }
    
    func customizationUIConfiguration() {
        let uiConfiguration = UIConfiguration {
            //Title and Subtitle
            $0.setColor(.white, forItem: .OnboardingScreenStartButtonTitle)
//            $0.setFont(.systemFont(ofSize: 18.0), forItem: .OnboardingScreenStartButton)
            $0.setColor(UIColor(MeiColor.red), forItem: .OnboardingScreenStartButtonBackground)
            
            //Other Elements
//            $0.setColor(.white, forItem: .OnboardingScreenBackground)
            $0.setColor(.black, forItem: .OnboardingScreenMessageLabelsText)
//            $0.setFont(.systemFont(ofSize: 14.0), forItem: .OnboardingScreenMessageLabels)
//            $0.setImage(UIImage(named: "custom_image_illumination")!, forItem: .OnboardingScreenIllumination)
//            $0.setImage(UIImage(named: "custom_image_accessories")!, forItem: .OnboardingScreenAccessories)
//            $0.setImage(UIImage(named: "custom_image_camera_level")!, forItem: .OnboardingScreenCameraLevel)
            
            //Hint Label
            $0.setColor(.white, forItem: .CameraScreenFrontHintLabelText)
//            $0.setFont(.systemFont(ofSize: 20.0), forItem: .CameraScreenHintLabel)
            $0.setColor(.black, forItem: .CameraScreenFrontHintLabelBackground)
            
            //Outline and Target Sector
            $0.setColor(UIColor(MeiColor.red), forItem: .CameraScreenStrokeActive)
            $0.setColor(UIColor(MeiColor.red), forItem: .CameraScreenStrokeNormal)
            $0.setColor(UIColor(MeiColor.red).withAlphaComponent(0.35), forItem: .CameraScreenSectorTarget)
            $0.setColor(UIColor(MeiColor.red), forItem: .CameraScreenSectorActive)
            
            //Loading Results
            $0.setColor(.lightGray, forItem: .ProcessingScreenBackground)
            $0.setColor(UIColor(MeiColor.red), forItem: .ProcessingScreenProgress)
            $0.setColor(.black, forItem: .ProcessingScreenTitleLabel)
            $0.setFont(.systemFont(ofSize: 20.0), forItem: .ProcessingScreenLabel)
            
            //Success
            $0.setImage(UIImage(named: "regula_success")!, forItem: .SuccessScreenImage)
            $0.setColor(.lightGray, forItem: .SuccessScreenBackground)
            
            //Retry
            $0.setColor(.black, forItem: .RetryScreenTitleLabelText)
            $0.setFont(.systemFont(ofSize: 22.0), forItem: .RetryScreenTitleLabel)

            $0.setColor(UIColor(MeiColor.red), forItem: .RetryScreenSubtitleLabelText)
            $0.setFont(.systemFont(ofSize: 18.0), forItem: .RetryScreenSubtitleLabel)

//            $0.setImage(UIImage(named: "custom_image_subject")!, forItem: .RetryScreenHintSubject)
//            $0.setImage(UIImage(named: "custom_image_environment")!, forItem: .RetryScreenHintEnvironment)

            $0.setColor(.black, forItem: .RetryScreenHintLabelsText)
            $0.setFont(.systemFont(ofSize: 16.0), forItem: .RetryScreenHintLabels)

            $0.setColor(.lightGray, forItem: .RetryScreenBackground)

            $0.setColor(.white, forItem: .RetryScreenRetryButtonTitle)
            $0.setFont(.systemFont(ofSize: 20.0), forItem: .RetryScreenRetryButton)
            $0.setColor(UIColor(MeiColor.red), forItem: .RetryScreenRetryButtonBackground)
        }

        FaceSDK.service.customization.configuration = uiConfiguration
        
        FaceSDK.service.localizationHandler = { localizationKey in
            // This will look up localization in `CustomLocalization.strings`.
            let result = NSLocalizedString(localizationKey, tableName: "CustomLocalization", comment: "")
            print("localizationKey: ",localizationKey)
            
            // Localization found in CustomLocalization.
            if localizationKey == "faceLivenessCameraLayoutPreparingService" {
                return LocalizedText.regula_strKeepDeviceStill.localized()
            } else if localizationKey == "hint.stayStill" {
                return LocalizedText.regula_hintStayStill.localized()
            } else if localizationKey == "hint.turnHead" {
                return LocalizedText.regula_turn_your_head_a_bit.localized()
            } else if localizationKey == "hint.fit2" {
                return LocalizedText.regula_hintFit2.localized()
            } else if localizationKey == "livenessProcessing.title.processing" {
                return LocalizedText.regula_livenessProcessingTitleProcessing.localized()
            } else if localizationKey == "livenssStart.promptText.cameraLevel" {
                return LocalizedText.regula_livenssStartPromptTextCameraLevel.localized()
            } else if localizationKey == "livenssStart.promptText.noAccessories" {
                return LocalizedText.regula_livenssStartPromptTextNoAccessories.localized()
            } else if localizationKey == "livenssStart.promptText.illumination" {
                return LocalizedText.regula_livenssStartPromptTextIllumination.localized()
            } else if localizationKey == "livenessGuide.button" {
                return LocalizedText.regula_livenessGuideButton.localized()
            } else if localizationKey == "livenessGuide.head" {
                return LocalizedText.regula_livenessGuideHead.localized()
            } else if localizationKey == "livenssStart.promptText.getReady" {
                return LocalizedText.regula_livenssStartPromptTextGetReady.localized()
            } else if localizationKey == "faceLivenessCameraLayoutPreparingService" {
                return LocalizedText.regula_faceLivenessCameraLayoutPreparingService.localized()
            } else if localizationKey == "hint.moveAway" {
                return LocalizedText.regula_hintMoveAway.localized()
            } else if localizationKey == "hint.lookStraight" {
                return LocalizedText.regula_hintLookStraight.localized()
            } else if localizationKey == " hint.lookStraight" {
                return LocalizedText.regula_hintLookStraight.localized()
            } else if localizationKey == "livenessRetry.action.retry" {
                return LocalizedText.regula_livenessRetryActionRetry.localized()
            } else if localizationKey == "livenessRetry.title.tryAgain" {
                return LocalizedText.regula_livenessRetryTitleTryAgain.localized()
            } else if localizationKey == "livenessRetry.text.guidelines" {
                return LocalizedText.regula_livenessRetryTextGuidelines.localized()
            } else if localizationKey == "livenessRetry.text.environment" {
                return LocalizedText.regula_livenessRetryTextEnvironment.localized()
            } else if localizationKey == "livenessRetry.text.subject" {
                return LocalizedText.regula_livenessRetryTextSubject.localized()
            } else if result != localizationKey {
                return result
            }
            
            // By returning nil we fallback to the default localization provided by SDK.
            return nil
        }
    }
}

extension FaceSDK {
    
    func initializeFace() -> AnyPublisher<Bool, Error> {
        Deferred {
            Future<Bool, Error> { promise in
                FaceSDK.service.initialize() { success, error in
                    if let error = error {
                        promise(.failure(error))
                    } else {
                        promise(.success(success))
                    }
                }
            }
        }.eraseToAnyPublisher()
    }
}

