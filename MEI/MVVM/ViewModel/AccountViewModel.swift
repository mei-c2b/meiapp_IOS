//
//  AccountViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import Foundation

class AccountViewModel: ObservableObject {
    @Published var userInfo: UserInfoModel?
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    func callLogoutApi(compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            let requestDict = logoutParams(request: CreateLogoutRequest(time_zone: "\(TimeZone.current.identifier)".lowercased(), fcm_token: Prefs.shared.isFCMToken, device_type: Constant.deviceType, language_id: Prefs.shared.isSelectedAppLanguage.id, ip_address: Constant.ipAddress))
            
            APIServices.shared.callCreateLogin(parameters: requestDict) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        Prefs.shared.isAccessToken = ""
                        Prefs.shared.isAccessTokenType = ""
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async {  [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                }
                compilation(false)
            }
        }
    }
    
    //Request
    private func logoutParams(request: CreateLogoutRequest) -> [String:Any] {
        var param: [String:Any] = [:]
        param["time_zone"] = request.time_zone?.lowercased()
        param["fcm_token"] = request.fcm_token
        param["device_type"] = request.device_type
        param["language_id"] = request.language_id
        param["ip_address"] = request.ip_address

        return param
    }
    
    func fetchUserInfoApi(compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            DispatchQueue.main.async {
                self.isLoading = true
            }
            APIServices.shared.callUserInfo { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self.userInfo = response?.data
                        Prefs.shared.isSupplierAccount = response?.data?.is_supplier ?? false
                        Prefs.shared.isProfileImage = response?.data?.customer_image ?? ""
                    }
                    self.showAlert = !(response?.statusCode == 200)
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            }
        }
    }
    
    func fetchSupplierInfoApi(compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            DispatchQueue.main.async  {
                self.isLoading = true
            }
            APIServices.shared.callUserInfo(supplier_id: 0) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.userInfo = response?.data
                        Prefs.shared.isSupplierAccount = response?.data?.is_supplier ?? false
                    }
                    self?.showAlert = !(response?.statusCode == 200)
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                    self?.showAlert = true
                }
                compilation(false)
            }
        }
    }
}
