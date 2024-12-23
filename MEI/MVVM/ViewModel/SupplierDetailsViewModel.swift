//
//  SupplierDetailsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

//import Foundation
//
//class SupplierDetailsViewModel: ObservableObject {
//    @Published var supplierInfo: UserInfoModel?
//    @Published var showAlert: Bool = false
//    @Published var isLoading: Bool = false
//    @Published var errorMessage: String?
//    @Published var userDocumentApprovalStatus: UserDocumentApprovalStatus?
//    
//    func callSupplierInfoApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
//        Task {
//            isLoading = true
//            APIServices.shared.callSupplierInfo(supplierID: supplierID) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = response?.message
//                    if response?.statusCode == 200 {
//                        self?.supplierInfo = response?.data
//                        Prefs.shared.isSupplierAccount = response?.data?.is_supplier ?? false
//                    }
//                    self?.showAlert = !(response?.statusCode == 200)
//                }
//                compilation(response?.statusCode == 200)
//            } failure: { error in
//                DispatchQueue.main.async { [weak self] in
//                    self?.isLoading = false
//                    self?.errorMessage = error
//                    self?.showAlert = true
//                }
//                compilation(false)
//            }
//        }
//    }
//    
//    func callUserDocumentApprovalStatusApi(compilation: @escaping (_ status: Bool) -> Void) {
//        Task {
////            isLoading = true
//            APIServices.shared.callUserDocumentApprovalStatus() { response in
//                DispatchQueue.main.async { [weak self] in
////                    self?.isLoading = false
//                    self?.errorMessage = response?.message
//                    if response?.statusCode == 200 {
//                        self!.userDocumentApprovalStatus = response?.data
//                    }
//                    self?.showAlert = !(response?.statusCode == 200)
//                    compilation(response?.statusCode == 200)
//                }
//            } failure: { error in
//                DispatchQueue.main.async { [weak self] in
////                    self?.isLoading = false
//                    self?.errorMessage = error
//                    self?.showAlert = true
//                }
//                compilation(false)
//            }
//        }
//    }
//}


import Foundation
import Combine

class SupplierDetailsViewModel: ObservableObject {
    @Published var isSupplierInfo: Bool = false
    @Published var supplierInfo: UserInfoModel = UserInfoModel()
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""
    @Published var userDocumentApprovalStatus: UserDocumentApprovalStatus?
    
    // MARK: - Properties for cancellation of async tasks (if needed)
       private var cancellables = Set<AnyCancellable>() // If you are using Combine
       private var task: Task<Void, Never>? // To hold reference for async tasks if needed
       private var taskUserStatus: Task<Void, Never>? // To hold reference for async tasks if needed
    
    
    func callSupplierInfoApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        // Cancel any previous async task (if needed)
        task?.cancel()

        task = Task {
            DispatchQueue.main.async {
                self.isLoading = true
            }
//            APIServices.shared.callSupplierInfo(supplierID: supplierID) { response in
            APIServices.shared.callSupplierInfo(supplierID: supplierID, requestId: "supplier detail api") { response in
                // Ensure updates are done on the main thread
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message ?? ""
                    if response?.statusCode == 200 {
                        if let supplierInfo = response?.data {
                            self?.isSupplierInfo = true
                            self?.supplierInfo = supplierInfo
                        } else {
                            self?.isSupplierInfo = false
                            self?.supplierInfo = UserInfoModel()
                        }
                        Prefs.shared.isSupplierAccount = self?.supplierInfo.is_supplier ?? false
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                // Ensure error handling is done on the main thread
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            }
        }
    }
    
    func callUserDocumentApprovalStatusApi(compilation: @escaping (_ status: Bool) -> Void) {
        taskUserStatus?.cancel()

        taskUserStatus = Task {
            
            // Start the API call
//            APIServices.shared.callUserDocumentApprovalStatus() { response in
            APIServices.shared.callUserDocumentApprovalStatus(requestId: "supplier detail customer status") { response in
                // Ensure updates are done on the main thread
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message ?? ""
                    if response?.statusCode == 200 {
                        self?.userDocumentApprovalStatus = response?.data
                        if self?.userDocumentApprovalStatus?.status == UserStatus.approved.rawValue {
                            compilation(true)
                        } else if self?.userDocumentApprovalStatus?.status == UserStatus.pending.rawValue || self?.userDocumentApprovalStatus?.status == UserStatus.rejected.rawValue || self?.userDocumentApprovalStatus?.status == UserStatus.deleted.rawValue || self?.userDocumentApprovalStatus?.status == UserStatus.incomplete.rawValue {
                            self?.errorMessage = self?.userDocumentApprovalStatus?.status_reason ?? ""
                            self?.showAlert = true
                            compilation(false)
                        } else {
                            compilation(false)
                        }
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                }
            } failure: { error in
                // Ensure error handling is done on the main thread
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            }
        }
    }
    
    func cancelSupplierDetailApi() {
        APIManager.shared.cancelRequest(withRequestId: "supplier detail api")
    }
    func cancelUserDocumentApprovalStatusApi() {
        APIManager.shared.cancelRequest(withRequestId: "supplier detail customer status")
    }
    
    // MARK: - Deinit Method for Manual Cleanup
        deinit {
            // Cancel any ongoing async task or subscription when the view model is deallocated
            task?.cancel()
            cancellables.removeAll() // Remove any Combine subscriptions if they exist
            print("SupplierDetailsViewModel has been deallocated")
        }
}
