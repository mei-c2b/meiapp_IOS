//
//  SignupViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 10/07/24.
//

import Foundation
import Network

class SignupViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var referralCode: String = ""
    

     @Published var isLoading = false
//     @Published var errorMessage: String?
    
    func validate() -> Bool {
        var isValid: Bool = false
        if email.isEmpty {
            
        } else if password.isEmpty {
            
        } else {
            isValid = true
        }
        return isValid
    }
    
    func getIFAddresses() -> [String] {
        var addresses = [String]()

        // Get list of all interfaces on the local machine:
        var ifaddr : UnsafeMutablePointer<ifaddrs>?
        guard getifaddrs(&ifaddr) == 0 else { return [] }
        guard let firstAddr = ifaddr else { return [] }

        // For each interface ...
        for ptr in sequence(first: firstAddr, next: { $0.pointee.ifa_next }) {
            let flags = Int32(ptr.pointee.ifa_flags)
            let addr = ptr.pointee.ifa_addr.pointee

            // Check for running IPv4, IPv6 interfaces. Skip the loopback interface.
            if (flags & (IFF_UP|IFF_RUNNING|IFF_LOOPBACK)) == (IFF_UP|IFF_RUNNING) {
                if addr.sa_family == UInt8(AF_INET) || addr.sa_family == UInt8(AF_INET6) {

                    // Convert interface address to a human readable string:
                    var hostname = [CChar](repeating: 0, count: Int(NI_MAXHOST))
                    if (getnameinfo(ptr.pointee.ifa_addr, socklen_t(addr.sa_len), &hostname, socklen_t(hostname.count),
                                    nil, socklen_t(0), NI_NUMERICHOST) == 0) {
                        let address = String(cString: hostname)
                        addresses.append(address)
                    }
                }
            }
        }

        freeifaddrs(ifaddr)
        return addresses
    }
    
    var useCodeAttributedString: AttributedString {
        let string = LocalizedText.use_code.localized()
        var attributedString = AttributedString(string)
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.semiBold(size: 13.0)
        attributedString.underlineStyle = .single
        return attributedString
    }
    
    var removeCodeAttributedString: AttributedString {
        let string = LocalizedText.remove_code.localized()
        var attributedString = AttributedString(string)
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.semiBold(size: 13.0)
        attributedString.underlineStyle = .single
        return attributedString
    }
    
    
    
    private var alreadyHaveAccountAttributedString: AttributedString {
        let string = LocalizedText.already_have_an_account.localized() + LocalizedText.login.localized() + LocalizedText.now.localized()
        var attributedString = AttributedString(string)
        // 1
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.medium(size: 13.0)


        // 2
        if let range = attributedString.range(of: LocalizedText.login.localized()) {
            attributedString[range].foregroundColor = MeiColor.black
            attributedString[range].font = MeiFontMontserrat.semiBold(size: 13.0)

            attributedString[range].underlineStyle = .single
        }

        return attributedString
    }
        
    var signupAttributtedString: AttributedString {
        let string = LocalizedText.login.localized()
        var attributedString = AttributedString(string)
        var attributedString2 = AttributedString(LocalizedText.already_have_an_account.localized() + " ")
        var attributedString3 = AttributedString(" " + LocalizedText.now.localized() + ".")
        
        attributedString2.foregroundColor = MeiColor.black
        attributedString2.font = MeiFontMontserrat.medium(size: 13.0)
        
        attributedString3.foregroundColor = MeiColor.black
        attributedString3.font = MeiFontMontserrat.medium(size: 13.0)
        
        // 1
        attributedString.foregroundColor = MeiColor.black
        attributedString.font = MeiFontMontserrat.semiBold(size: 13.0)
        attributedString.underlineStyle = .single
        return (attributedString2 + attributedString + attributedString3)
    }
    
    func callSignupApi(compilation: @escaping (_ status: Bool,_ message: String) -> Void) {
        isLoading = true
        Task {
            let ip_address = getIFAddresses()
            print("ip_address: \(ip_address)")
            
            let requestDict = signupParams(request: CreateSignupRequest(email: email, password: password, time_zone: "\(TimeZone.current.identifier)", fcm_token: "", device_type: Constant.deviceType, language_id: Prefs.shared.isSelectedAppLanguage.id, ip_address: Constant.ipAddress, referred_by: referralCode))
            APIServices.shared.callCreateSignup(parameters: requestDict) { response in
                DispatchQueue.main.async {
//                    self.errorMessage = response?.message
                    self.isLoading = false
                }
                if let response = response {
                    print(response)
                    
                    
                    //                Prefs.shared.isDeviceToken = "1234567890"
                    compilation(response.statusCode == 200 ? true : false, response.message ?? "")
                }
            }
        failure: { error in
            DispatchQueue.main.async {
//                    self.errorMessage = response?.message
                self.isLoading = false
            }
            print(error)
            compilation(false, error)
        }
        }
    }
    
    //Request
    private func signupParams(request: CreateSignupRequest) -> [String:Any] {
        var param: [String:Any] = [:]
        param["email"] = request.email
        param["password"] = request.password
        param["time_zone"] = request.time_zone
        param["fcm_token"] = request.fcm_token
        param["device_type"] = request.device_type
        param["language_id"] = request.language_id
        param["ip_address"] = request.ip_address
        param["referred_by"] = request.referred_by
        return param
    }
    
}



