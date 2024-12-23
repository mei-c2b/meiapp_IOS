//
//  RaiseDisputeViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 12/12/24.
//

import Foundation
import Combine

class RaiseDisputeViewModel: ObservableObject {
    @Published var arrDisputeType: [BookingDisputeType] = []
    @Published var selectionReason: [String] = []
    @Published var isLoading = false
    @Published var isShowAlert = false
    @Published var errorMessage = ""
    
    // MARK: - Properties for cancellation of async tasks (if needed)
    private var cancellables = Set<AnyCancellable>() // If you are using Combine
    private var task: Task<Void, Never>? // To hold reference for async tasks if needed
    private var taskRaiseDispute: Task<Void, Never>? // To hold reference for async tasks if needed
    
    func getBookingDisputeType() {
        if task != nil {
            task?.cancel()
            print("get booking dispute type api stopped.")
        }
        task = Task {
            print("get booking dispute type api start.")
            APIServices().getBookingDisputeTypes(requestId: "cs") { result in
                print("get booking dispute type api stopped.")
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.arrDisputeType = result?.data ?? []
                    self?.selectionReason = self?.arrDisputeType.map({ $0.name }) ?? []
                }
            } failure: { failureMsg in
                print("get booking dispute type api stopped.")
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                    self?.isShowAlert = true
                }
            }
        }
    }
    
    func postRaiseDispute(bookingID: Int, reasonID: Int, completion: @escaping (Bool) -> Void) {
        if taskRaiseDispute != nil {
            taskRaiseDispute?.cancel()
            print("post raise dispute type api stopped.")
        }
        taskRaiseDispute = Task {
            print("post raise dispute type api start.")
            APIServices().postRaiseDispute(requestId: "cs",bookingID: bookingID, reasonID: reasonID) { result in
                print("post raise dispute type api stopped.")
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = result?.message ?? ""
                    completion(result?.status ?? false)
                }
            } failure: { failureMsg in
                print("post raise dispute type api stopped.")
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                    self?.isShowAlert = true
                    completion(false)
                }
            }
        }
    }
    
    // MARK: - Cleanup Method
    func cleanup() {
        // Cancel the tasks manually if necessary
        task?.cancel()
        taskRaiseDispute?.cancel()
        
        // Reset all properties
        isLoading = false
        isShowAlert = false
        errorMessage = ""
        
        // Remove any Combine subscriptions
        cancellables.removeAll()
    }

    // MARK: - Deinit Method for Manual Cleanup
    deinit {
        print("RaiseDisputeViewModel has been deallocated")
        cleanup() // Cleanup tasks and subscriptions
    }
    
}
