//
//  HereAddressAutoCompleteViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 04/12/24.
//

import Foundation
import Combine

class HereAddressAutoCompleteViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var isShowAlert: Bool = false
    @Published var errorMessage: String = ""
    @Published var searchKeyword: String = ""
    @Published var autocompleteList: [HereAutoCompleteItemDetail] = []
    @Published var addressId: String = ""
    @Published var hereLookup: HereLookup?

    // MARK: - Properties for cancellation of async tasks (if needed)
    private var cancellables = Set<AnyCancellable>() // If you are using Combine
    private var task: Task<Void, Never>? // To hold reference for async tasks if needed
    private var taskSelectAddress: Task<Void, Never>? // To hold reference for async tasks if needed
    
    private var count: Int = 0
    
//    func getHereAutoCompleteList() {
//       
//        isLoading = true
//        
//        // Cancel any previous async task (if needed)
//        task?.cancel()
//
//        task = Task { [weak self] in
//            //await
//            print("here sdk api start.")
//            self?.performAutoCompleteSearch()
//        }
//    }
    
    func onChangeSearchKeywordHereAutoCompleteList() {
        // Cancel any previous async task (if needed)
        if task != nil {
            task?.cancel()
            print("here sdk api stopped.")
        }
      
        if searchKeyword.isEmpty {
            autocompleteList = []
        } else {
            count += 1
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.count -= 1
                if self.count == 0 {
                    self.task = Task { [weak self] in
                        //await
                        print("here sdk api start.")
                        self?.performAutoCompleteSearch()
                    }
                }
            }
        }
    }

    private func performAutoCompleteSearch() {
        //await
        APIServices.shared.getHereAutoCompleteList(keyword: searchKeyword) { [weak self] result in
            print("here sdk api stopped.")
            DispatchQueue.main.async {
                self?.autocompleteList = result?.items ?? []
                self?.isLoading = false
            }
        } failure: { [weak self] failureMsg in
            DispatchQueue.main.async {
                self?.autocompleteList = []
                self?.isLoading = false
                self?.errorMessage = "result not found!"
                self?.isShowAlert = true
            }
        }
    }
    
    func getHereAddressLookup(status: @escaping (_ : Bool) -> Void) {
        isLoading = true
        // Cancel any previous async task (if needed)
        taskSelectAddress?.cancel()

        taskSelectAddress = Task { [weak self] in
            //await
            self?.performAddressLookup(status: status)
        }
    }

    private func performAddressLookup(status: @escaping (_ : Bool) -> Void) {
        //await
        APIServices.shared.getHerelookup(id: addressId) { [weak self] result in
            DispatchQueue.main.async {
                self?.hereLookup = result?.lookup
                self?.isLoading = false
                status(result?.lookup != nil ? true : false)
            }
        } failure: { [weak self] failureMsg in
            DispatchQueue.main.async {
                self?.hereLookup = nil
                self?.errorMessage = "address not found!"
                self?.isLoading = false
                self?.isShowAlert = true
                status(false)
            }
        }
    }

    // MARK: - Cleanup Method
    func cleanup() {
        // Cancel the tasks manually if necessary
        task?.cancel()
        taskSelectAddress?.cancel()
        
        // Reset all properties
        isLoading = false
        isShowAlert = false
        errorMessage = ""
        searchKeyword = ""
        autocompleteList = []
        addressId = ""
        hereLookup = nil
        
        // Remove any Combine subscriptions
        cancellables.removeAll()
    }

    // MARK: - Deinit Method for Manual Cleanup
    deinit {
        print("HereAddressAutoCompleteViewModel has been deallocated")
        cleanup() // Cleanup tasks and subscriptions
    }
}

//
//class HereAddressAutoCompleteViewModel: ObservableObject {
//    @Published var isLoading: Bool = false
//    @Published var isShowAlert: Bool = false
//    @Published var errorMessage: String = ""
//    @Published var searchKeyword: String = ""
//    @Published var autocompleteList: [HereAutoCompleteItemDetail] = []
//    @Published var addressId: String = ""
//    @Published var hereLookup: HereLookup?
//
//    // MARK: - Properties for cancellation of async tasks (if needed)
//    private var cancellables = Set<AnyCancellable>() // If you are using Combine
//    private var task: Task<Void, Never>? // To hold reference for async tasks if needed
//    private var taskSelectAddress: Task<Void, Never>? // To hold reference for async tasks if needed
//    
//    func getHereAutoCompleteList() {
//        DispatchQueue.main.async { [weak self] in
//            self?.isLoading = true
//        }
//        // Cancel any previous async task (if needed)
//        task?.cancel()
//
//        task = Task { [weak self] in
//            // Ensure async calls are weakly captured to avoid retain cycle
//            await self?.performAutoCompleteSearch()
//        }
//    }
//
//    private func performAutoCompleteSearch() async {
//        await APIServices.shared.getHereAutoCompleteList(keyword: searchKeyword) { [weak self] result in
//            DispatchQueue.main.async {
//                self?.autocompleteList = result?.items ?? []
//                self?.isLoading = false
//            }
//        } failure: { [weak self] failureMsg in
//            DispatchQueue.main.async {
//                self?.autocompleteList = []
//                self?.isLoading = false
//                self?.errorMessage = "result not found!"
//                self?.isShowAlert = true
//            }
//        }
//    }
//    
//    func getHereAddressLookup(status: @escaping (_ : Bool) -> Void) {
//        isLoading = true
//        // Cancel any previous async task (if needed)
//        taskSelectAddress?.cancel()
//
//        taskSelectAddress = Task { [weak self] in
//            // Ensure async calls are weakly captured to avoid retain cycle
//            await self?.performAddressLookup(status: status)
//        }
//    }
//
//    private func performAddressLookup(status: @escaping (_ : Bool) -> Void) async {
//        await APIServices.shared.getHerelookup(id: addressId) { [weak self] result in
//            DispatchQueue.main.async {
//                self?.hereLookup = result?.lookup
//                self?.isLoading = false
//                status(result?.lookup != nil ? true : false)
//            }
//        } failure: { [weak self] failureMsg in
//            DispatchQueue.main.async {
//                self?.hereLookup = nil
//                self?.errorMessage = "address not found!"
//                self?.isLoading = false
//                self?.isShowAlert = true
//                status(false)
//            }
//        }
//    }
//    
//    func manualCleanup() {
//       task?.cancel()
//       taskSelectAddress?.cancel()
//       cancellables.removeAll()
//       isLoading = false
//       isShowAlert = false
//       errorMessage = ""
//       searchKeyword = ""
//       autocompleteList = []
//       addressId = ""
//       hereLookup = nil
//   }
//    
//    // MARK: - Deinit Method for Manual Cleanup
//    deinit {
//        // Cancel any ongoing async task or subscription when the view model is deallocated
//        task?.cancel()
//        taskSelectAddress?.cancel()
//        cancellables.removeAll() // Remove any Combine subscriptions if they exist
//        print("HereAddressAutoCompleteViewModel has been deallocated")
//    }
//}


//class HereAddressAutoCompleteViewModel: ObservableObject {
//    @Published var isLoading: Bool = false
//    @Published var isShowAlert: Bool = false
//    @Published var errorMessage: String = ""
//    @Published var searchKeyword: String = ""
//    @Published var autocompleteList: [HereAutoCompleteItemDetail] = []
//    @Published var addressId: String = ""
//    @Published var hereLookup: HereLookup?
//    
//    // MARK: - Properties for cancellation of async tasks (if needed)
//    private var cancellables = Set<AnyCancellable>() // If you are using Combine
//    private var task: Task<Void, Never>? // To hold reference for async tasks if needed
//    private var taskSelectAddress: Task<Void, Never>? // To hold reference for async tasks if needed
//    
//    func getHereAutoCompleteList() {
//        DispatchQueue.main.async { [weak self] in
//            self?.isLoading = true
//        }
//        // Cancel any previous async task (if needed)
//        task?.cancel()
//
//        task = Task {
//            APIServices.shared.getHereAutoCompleteList(keyword: searchKeyword) { result in
//                DispatchQueue.main.async { [weak self] in
//                    self?.autocompleteList = result?.items ?? []
//                    self?.isLoading = false
//                }
//            } failure: { failureMsg in
//                DispatchQueue.main.async { [weak self] in
//                    self?.autocompleteList = []
//                    self?.isLoading = false
//                    self?.errorMessage = "result not found!"
//                    self?.isShowAlert = true
//                }
//            }
//        }
//    }
//    
//    func getHereAddressLookup(status: @escaping (_ : Bool) -> Void) {
//        isLoading = true
//        // Cancel any previous async task (if needed)
//        taskSelectAddress?.cancel()
//
//        taskSelectAddress = Task {
//            APIServices.shared.getHerelookup(id: addressId) { result in
//                DispatchQueue.main.async { [weak self] in
//                    self?.hereLookup = result?.lookup
//                    self?.isLoading = false
//                    status(result?.lookup != nil ? true : false)
//                }
//            } failure: { failureMsg in
//                DispatchQueue.main.async { [weak self] in
//                    self?.hereLookup = nil
//                    self?.errorMessage = "address not found!"
//                    self?.isLoading = false
//                    self?.isShowAlert = true
//                    status(false)
//                }
//            }
//        }
//    }
//    
//    // MARK: - Deinit Method for Manual Cleanup
//        deinit {
//            // Cancel any ongoing async task or subscription when the view model is deallocated
//            task?.cancel()
//            taskSelectAddress?.cancel()
//            cancellables.removeAll() // Remove any Combine subscriptions if they exist
//            print("HereAddressAutoCompleteViewModel has been deallocated")
//        }
//
//    
//}
