//
//  VerificationService.swift
//  MEI
//
//  Created by Visions  IOS on 10/01/25.
//

import Foundation
import Veriff
import UIKit

class VerificationService: ObservableObject {
    
    @Published var verification: VeriffVerification?
    @Published var isLoading: Bool = false
    @Published var showAlert: Bool = false
    @Published var message: String = ""
    private var inProgress: Bool = false
    
    let veriff = VeriffSdk.shared
    
    init() {
        veriff.delegate = self
    }
    
    func veriffSession() {
        if inProgress == false {
            inProgress = true
            isLoading = true
            APIServices.shared.postGenerateVeriffSession { result in
                DispatchQueue.main.async {
                    self.inProgress = false
                    self.verification = result?.verification
                    if let sessionUrl = self.verification?.url, sessionUrl.isEmpty == false, let sessionID = self.verification?.id, sessionID.isEmpty == false {
                        self.saveSession(id: sessionID)
                    } else {
                        self.isLoading = false
                        self.message = LocalizedText.something_went_wrong.localized()
                        self.showAlert = true
                    }
                }
            } failure: { failureMsg in
                DispatchQueue.main.async {
                    self.inProgress = false
                    self.isLoading = false
                    self.message = failureMsg
                    self.showAlert = true
                }
            }
        }
    }
    
     private func saveSession(id:String) {
       if inProgress == false {
           APIServices.shared.putSaveDocumentSession(id: id) { result in
               DispatchQueue.main.async {
                   self.inProgress = false
                   self.isLoading = false
                   self.message = result?.message ?? LocalizedText.something_went_wrong.localized()
                   self.showAlert = !(result?.statusCode == 200)
                   if result?.statusCode == 200 {
                       if let sessionUrl = self.verification?.url, sessionUrl.isEmpty == false, let sessionID = self.verification?.id, sessionID.isEmpty == false {
                           let branding = VeriffSdk.Branding()
                           branding.logo = UIImage(named: "splash_appicon.png")
//                           branding.background = UIColor.systemBackground
//                           branding.onBackground = UIColor.onBackground
//                           branding.onBackgroundSecondary = UIColor.onBackgroundSecondary
//                           branding.onBackgroundTertiary = UIColor.onBackgroundTertiary
                           branding.primary = UIColor(MeiColor.red)
                           branding.onPrimary = UIColor(MeiColor.lightPink)
                           branding.secondary = UIColor(MeiColor.red)
                           branding.onSecondary = UIColor(MeiColor.red)
                           branding.cameraOverlay = UIColor.clear
                           branding.onCameraOverlay = UIColor(MeiColor.white)
                           branding.outline = UIColor(MeiColor.white)
                           branding.error = UIColor(MeiColor.red)
                           branding.success = UIColor(MeiColor.green)
                           branding.buttonRadius = 48.0
                           branding.font = VeriffSdk.Branding.Font(regular: "Font", medium: "Font-Medium", bold: "Font-Bold")
                           let configuration = VeriffSdk.Configuration(branding: branding, languageLocale: Locale(identifier: Prefs.shared.isSelectedAppLanguage.code))
                           
//                           self.veriff.startAuthentication(sessionUrl: sessionUrl)
                           self.veriff.startAuthentication(sessionUrl: sessionUrl, configuration: configuration)
                       }
                   }
               }
           } failure: { failureMsg in
               DispatchQueue.main.async {
                   self.inProgress = false
                   self.isLoading = false
                   self.message = failureMsg
                   self.showAlert = true
               }
           }
       }
    }
    
    private func saveSession(id: String, isSuccess: Bool) {
        if inProgress == false {
            self.inProgress = true
            self.isLoading = true
            APIServices.shared.putSaveDocumentSession(id: id) { result in
                DispatchQueue.main.async {
                    self.inProgress = false
                    self.isLoading = false
                    self.message = result?.message ?? LocalizedText.something_went_wrong.localized()
                    if result?.statusCode != 200 {
                        self.showAlert = true
                    }
                }
            } failure: { failureMsg in
                DispatchQueue.main.async {
                    self.inProgress = false
                    self.isLoading = false
                    self.message = failureMsg
                    self.showAlert = true
                }
            }
        }

    }
    
    
}
extension VerificationService: VeriffSdkDelegate {
    
    func sessionDidEndWithResult(_ result: Veriff.VeriffSdk.Result) {
        switch result.status {
        case .done:
            // The end-user successfully submitted the session
            print("end-user successfully")
            if let sessionUrl = self.verification?.url, sessionUrl.isEmpty == false, let sessionID = self.verification?.id, sessionID.isEmpty == false {
                Prefs.shared.isVeriffSessionID = sessionID
            } else {
                self.message = LocalizedText.something_went_wrong.localized()
                self.showAlert = true
            }
            break
        case .canceled:
            // The end-user canceled the verification process.
            print("end-user canceled the verification process")
            saveSession(id: Prefs.shared.isVeriffSessionID, isSuccess: false)
            break
        case .error(let error):
            print("did end veriff error: \(error)")
            saveSession(id: Prefs.shared.isVeriffSessionID, isSuccess: false)
            //            switch error {
            //
            //            default:
            //                <#code#>
            //            }
        @unknown default:
            print("did end veriff error: unknown")
        }
    }
}

/*callPostAPI is success({
    status = success;
    verification =     {
        host = "https://magic.veriff.me";
        id = "64fc9586-2a5a-499d-b760-eb2dd4a5656a";
        sessionToken = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3MzY0OTk1NzAsInNlc3Npb25faWQiOiI2NGZjOTU4Ni0yYTVhLTQ5OWQtYjc2MC1lYjJkZDRhNTY1NmEiLCJpaWQiOiIwMGIyZGJlYi0yMjg2LTRmYTMtYTcyOS1kMzczZDM4MDRjYjQifQ.VjiqvvndhTqsLNUsKvuI4fD7D1LiGJSW64EWeEr0H5k";
        status = created;
        url = "https://magic.veriff.me/v/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3MzY0OTk1NzAsInNlc3Npb25faWQiOiI2NGZjOTU4Ni0yYTVhLTQ5OWQtYjc2MC1lYjJkZDRhNTY1NmEiLCJpaWQiOiIwMGIyZGJlYi0yMjg2LTRmYTMtYTcyOS1kMzczZDM4MDRjYjQifQ.VjiqvvndhTqsLNUsKvuI4fD7D1LiGJSW64EWeEr0H5k";
        vendorData = "<null>";
    };
})*/

