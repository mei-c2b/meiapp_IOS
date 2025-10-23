//
//  IDVerificationViewModel.swift
//  MEI
//
//  Created by ios6 on 12/09/25.
//

import Foundation
import SwiftUI

class IDVerificationViewModel: ObservableObject {
    //
    @Published  var showPhotoPickerOption = false
    @Published  var showPhotoLibrary = false
    @Published  var showCamera = false
    //
    @Published var alertMessage: String?
    @Published var idProofFront : UIImage = UIImage(named: "placeholder_profile")!
    @Published var selectedProofType: String = "0"
    @Published var idProofBack : UIImage = UIImage(named: "placeholder_profile")!
    @Published var picture = UIImage(named: "placeholder_profile")!
    @Published var isLoading:Bool = false
    @Published var errorMessage:String = ""
    @Published var verifyDoc : VerifyDocumentRequest?
    //
    
    @Published  var isVerifySuccessfully = false
    @Published  var showVerifyStatus = false
    
    
    func verifyDocumentApi() {
        isLoading = true
        Task {
            APIServices.shared.verifyDocument(
                frontImage: idProofFront,
                backImage: idProofBack,
                userImage: picture,
                parameters: nil,
                success: { response in
                    DispatchQueue.main.async { [weak self] in
                        self?.verifyDoc = response
                        self?.errorMessage = response?.message ?? ""
                        self?.alertMessage = response?.message ?? ""
                        self?.isLoading = false
                        self?.idProofFront = UIImage(named: "placeholder_profile")!
                        self?.idProofBack = UIImage(named: "placeholder_profile")!
                        self?.picture = UIImage(named: "placeholder_profile")!
                        //
                        print(" ver - status \(String(describing: self?.verifyDoc?.data?.verificationStatus)) msg - \(String(describing: self?.verifyDoc?.message)) code \(String(describing: self?.verifyDoc?.statusCode)) - status \(String(describing: self?.verifyDoc?.status))")
                        self?.showVerifyStatus = true
                        if(self?.verifyDoc?.data?.verificationStatus == "Approved"){
                            self?.isVerifySuccessfully = true
                        }else {
                            self?.isVerifySuccessfully = false
                        }
                    }
                   // compilation(response?.statusCode == 200)
                },
                failure: { failureMsg in
                    DispatchQueue.main.async { [weak self] in
                        self?.verifyDoc = nil
                        self?.errorMessage = failureMsg
                        self?.alertMessage = failureMsg
                        self?.isLoading = false
                        self?.idProofFront = UIImage(named: "placeholder_profile")!
                        self?.idProofBack = UIImage(named: "placeholder_profile")!
                        self?.picture = UIImage(named: "placeholder_profile")!
                        //
                        self?.showVerifyStatus = true
                        self?.isVerifySuccessfully = false
                    }
                   // compilation(false)
                }
            )
        }
    }

    
}
