//
//  FullProccessingViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 11/02/25.
//

import Foundation


class FullProccessingViewModel: ObservableObject {
   
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var approvalStatus: String?
    @Published var statusReason: String?
    @Published var documentVerificationResponse: String?
    
    func callUserUpdateApprovalStatusApi(compilation: @escaping (_ status: Bool,_ message: String) -> Void) {
        Task {
            isLoading = true
            let requestDict = ["approval_status": approvalStatus ?? "", "status_reason": statusReason ?? "", "document_verification_response": documentVerificationResponse ?? ""]
            print("requestDict: \(requestDict)")
            APIServices.shared.callUserUpdateApprovalStatus(parameters: requestDict) { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                }
                compilation(response?.statusCode == 200, response?.message ?? "")
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                }
                compilation(false, error)
            }
        }
    }
    
}

// Extend NSObject to add toDictionary for handling nested objects
extension NSObject {
    func toDictionary() -> [String: Any] {
        var dict = [String: Any]()
        let mirror = Mirror(reflecting: self)
        
        for child in mirror.children {
            if let label = child.label {
                dict[label] = child.value
            }
        }
        
        return dict
    }
}

// Function to convert NSObject to JSON string
func convertToJSONString(object: NSObject) -> String? {
    do {
        // Convert object to dictionary
        let dict = object.toDictionary()
        
        // Serialize the dictionary to JSON Data
        let jsonData = try JSONSerialization.data(withJSONObject: dict, options: .prettyPrinted)
        
        // Convert JSON Data to a JSON String
        if let jsonString = String(data: jsonData, encoding: .utf8) {
            return jsonString
        }
    } catch {
        print("Error serializing object to JSON: \(error)")
    }
    return nil
}


// Function to convert NSObject to JSON string
func convertToJSONString(object: NSArray) -> String? {
    do {
        // Convert object to dictionary
        let dict = object.toDictionary()
        
        // Serialize the dictionary to JSON Data
        let jsonData = try JSONSerialization.data(withJSONObject: dict, options: .prettyPrinted)
        
        // Convert JSON Data to a JSON String
        if let jsonString = String(data: jsonData, encoding: .utf8) {
            return jsonString
        }
    } catch {
        print("Error serializing object to JSON: \(error)")
    }
    return nil
}
