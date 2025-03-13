////
////  SignInWithAppleManager.swift
////  MEI
////
////  Created by Visions  IOS on 12/03/25.
////
//
//import Foundation
//import AuthenticationServices
//import StoreKit
//
//class SignInWithAppleManager: NSObject, ASAuthorizationControllerDelegate, ObservableObject {
//    
//    @Published var userIdentifier: String? = nil
//    @Published var isAuthenticated: Bool = false
//    @Published var isAuthenticatError: String? = nil
//    
//    private static let keychainUserID = "appleuserIDKey"
//
//    override init() {
//        super.init()
//    }
//    
////    func user
//    
//    func startSignInWithAppleFlow() {
//        let request = ASAuthorizationAppleIDProvider().createRequest()
//        request.requestedScopes = [.fullName, .email]
//        
//        let controller = ASAuthorizationController(authorizationRequests: [request])
//        controller.delegate = self
//        controller.presentationContextProvider = self
//        controller.performRequests()
//    }
//    
//    // ASAuthorizationControllerDelegate method
//    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
//        if let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential {
//            // Retrieve the user identifier and authenticate with your backend
//            userIdentifier = appleIDCredential.user
//          
//            isAuthenticated = true
//            
//            // Send the authorization token to the backend for verification
//            verifyAppleID(appleIDCredential: appleIDCredential)
//        }
//    }
//    
//    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
//        print("Sign in with Apple failed: \(error.localizedDescription)")
//    }
//    
//    private func verifyAppleID(appleIDCredential: ASAuthorizationAppleIDCredential) {
//        // Send the identity token to your backend for validation
//        guard let identityToken = appleIDCredential.identityToken,
//              let identityTokenString = String(data: identityToken, encoding: .utf8) else {
//            return
//        }
//        
//        // Call your backend API to validate the token and link the user
////        sendIdentityTokenToBackend(identityToken: identityTokenString)
//    }
//    
////    private func sendIdentityTokenToBackend(identityToken: String) {
////        // Example server URL
////        let serverURL = URL(string: "https://yourserver.com/api/verifyAppleID")!
////        
////        var request = URLRequest(url: serverURL)
////        request.httpMethod = "POST"
////        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
////        
////        // Send identity token to backend to verify the user
////        let body: [String: Any] = ["identityToken": identityToken]
////        request.httpBody = try? JSONSerialization.data(withJSONObject: body, options: [])
////        
////        let task = URLSession.shared.dataTask(with: request) { data, response, error in
////            if let error = error {
////                print("Error verifying Apple ID: \(error.localizedDescription)")
////                return
////            }
////            
////            guard let data = data, let jsonResponse = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] else {
////                return
////            }
////            
////            if let isValid = jsonResponse["isValid"] as? Bool, isValid {
////                DispatchQueue.main.async {
////                    self.isAuthenticated = true
////                }
////            } else {
////                DispatchQueue.main.async {
////                    self.isAuthenticated = false
////                }
////            }
////        }
////        
////        task.resume()
////    }
//}
//
//// Make the controller provide the presentation context
//extension SignInWithAppleManager: ASAuthorizationControllerPresentationContextProviding {
//    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
//        return UIApplication.shared.windows.first { $0.isKeyWindow }!
//    }
//}
//
