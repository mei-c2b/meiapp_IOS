//
//  AccountViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import Foundation

class AccountViewModel: ObservableObject {
    @Published var actualReviews: [Review] = []
    @Published var reviews: [Review] = []
    @Published var actualQualifications: [Qualification] = []
    @Published var qualifications: [Qualification] = []
    @Published var availability: [Availability] = []
    
    @Published var userInfo: UserInfoModel?
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let slottime: String = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. <b>Quisque</b> <i>phasellus</i> <u>finibus</u> <strong>elementum</strong> <em>sollicitudin</em>."
    
    
//    "08:00 <span>&#8594;</span> 10:00 \n 08:00 <span >&#8594;</span> 10:00 \n 08:00 <span >&#8594;</span> 10:00 \n 08:00 <span >&#8594;</span> 10:00"
    
    let exampleHTML = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. <b>Quisque</b> <i>phasellus</i> <u>finibus</u> <strong>elementum</strong> <em>sollicitudin</em>."
    
    func fetchReview() {
        actualReviews = [
         
        ]
        reviews = actualReviews
    }
    
    func fetchQualification() {
        actualQualifications = [
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00"),
         Qualification(id: "#544564564", message: "test review Qualification", creation_date: "15 Jun 24  |  10:00")
        ]
        qualifications = actualQualifications
    }
    
    func fetchAvailability() {

        var slots: [Slot] = [
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots1: [Slot] = [
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots2: [Slot] = [
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots3: [Slot] = [
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots4: [Slot] = [
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots5: [Slot] = [
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots6: [Slot] = [
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        
        availability = [
            Availability.init(id: "csddc", day: LocalizedText.sunday.localized(), status: true, slots: slots),
            Availability.init(id: "csdsc", day: LocalizedText.monday.localized(), status: true, slots: slots1),
            Availability.init(id: "csdcdas", day: LocalizedText.tuesday.localized(), status: true, slots: slots2),
            Availability.init(id: "csddac", day: LocalizedText.wednesday.localized(), status: true, slots: slots3),
            Availability.init(id: "csdxxc", day: LocalizedText.thursday.localized(), status: true, slots: slots4),
            Availability.init(id: "csaxdc", day: LocalizedText.friday.localized(), status: true, slots: slots5),
            Availability.init(id: "csdcdvc", day: LocalizedText.saturday.localized(), status: true, slots: slots6)
        ]
    }
    
    func callLogoutApi(compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            let requestDict = logoutParams(request: CreateLogoutRequest(time_zone: "\(TimeZone.current.identifier)".lowercased(), fcm_token: "testv", device_type: "iOS", language_id: Prefs.shared.isSelectedAppLanguage.id, ip_address: "0.0.0.0"))
            
            APIServices.shared.callCreateLogin(parameters: requestDict) { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        Prefs.shared.isAccessToken = ""
                        Prefs.shared.isAccessTokenType = ""
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                    compilation(false)
                }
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
    
    func callUserInfoApi(compilation: @escaping (_ status: Bool) -> Void) {
        Task {
            isLoading = true
            APIServices.shared.callUserInfo { response in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self.userInfo = response?.data
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error
                    compilation(false)
                }
            }
        }
    }
}
