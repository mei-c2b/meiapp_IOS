//
//  BookingViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 15/10/24.
//

import Foundation

class BookingViewModel: ObservableObject {
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    
    func callCreateBookingsApi(compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.callCreateBookingsApi(parameters: [:]) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message
                    self?.isLoading = false
                    compilation((response?.statusCode ?? 0) == 200)
                }
            }
            failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error.description
                    self?.isLoading = false
                    compilation(false)
                }
                print(error)
            }
        }
    }
    
}
