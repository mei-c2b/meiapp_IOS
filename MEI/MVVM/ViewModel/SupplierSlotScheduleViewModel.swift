//
//  SupplierSlotScheduleViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import Foundation
import SwiftUI
import UIKit

class SupplierSlotScheduleViewModel: ObservableObject {
    @Published var actualSlotSchedules: [Availability] = []
    @Published var slotSchedules: [Availability] = []
    
    @Published var schedulesDaysArr: [SchedulesDataModel] = []
    
    private let slottime: String = ""
    
    @Published var showingAlert : Bool = false
    @Published var isLoading : Bool = false
    @Published var errorMessage : String?
    @Published var alertMessage : String?
    
    func validation() -> Bool {
        var status: Bool = false
        var scheduleSelected = false
        for i in 0..<schedulesDaysArr.count {
            if schedulesDaysArr[i].day_on {
                scheduleSelected = true
            }
        }
        
        if scheduleSelected == false {
            alertMessage = "please selecte one schedule"
            showingAlert = true
        } else {
            status = true
        }
        return status
    }
    
    
    func getSchedulesApiHit(){
        isLoading = true
        Task {
            APIServices.shared.getScheduleApi { response in
                DispatchQueue.main.async { [weak self] in
                    self?.schedulesDaysArr = response?.data ?? []
                    self?.alertMessage = response?.message ?? ""
                    self?.errorMessage = response?.message ?? ""
                    self?.isLoading = false
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.alertMessage = failureMsg
                    self?.errorMessage = failureMsg
                    self?.isLoading = false
                    self?.showingAlert = true
                }
            }
        }
    }
    
    func toggleMainDaySchedule(mainIndex:Int) {
        var scheduleInsideArrayObject = self.schedulesDaysArr[mainIndex]
        
        if scheduleInsideArrayObject.day_on == true {
            
            if scheduleInsideArrayObject.schedules == nil || scheduleInsideArrayObject.schedules.count == 0 {
                
                scheduleInsideArrayObject.schedules.append(SchedulesInnerDataModel.init(id: 0, supplier_id: 2, day_id: scheduleInsideArrayObject.day_id, availability: true, start_time: "00:00", end_time: "00:00"))
                self.schedulesDaysArr[mainIndex] = scheduleInsideArrayObject
            }
            
        }
    }
    
    // initial add day on enable day and after add
    func checkAndAddInsideSchedule(mainIndex:Int) {
        var scheduleInsideArrayObject = self.schedulesDaysArr[mainIndex]
        print(scheduleInsideArrayObject.schedules.last!.end_date.compare(scheduleInsideArrayObject.schedules.last!.start_date))
        if scheduleInsideArrayObject.schedules != nil && scheduleInsideArrayObject.schedules.count != 0 {
            if (scheduleInsideArrayObject.schedules.last!.start_date.timeIntervalSince1970) >= (scheduleInsideArrayObject.schedules.last!.end_date.timeIntervalSince1970)   {
                alertMessage = "start date should less than end date"
                showingAlert = true
                return
            }
        }
        
        if scheduleInsideArrayObject.day_on == true {
            scheduleInsideArrayObject.schedules.append(SchedulesInnerDataModel.init(id: 0, supplier_id: 2, day_id: scheduleInsideArrayObject.day_id, availability: true, start_time: "00:00", end_time: "00:00"))
            self.schedulesDaysArr[mainIndex] = scheduleInsideArrayObject
            
        }
    }
    
    func removeInsideScheduleIn(mainIndex:Int, indexInside : Int) {
        self.schedulesDaysArr[mainIndex].schedules.remove(at: indexInside)
    }
    
    func postScheduleData(){
        Task {
            
            var params = NSMutableDictionary()
            do {
                let encoder = JSONEncoder()
                encoder.outputFormatting = .prettyPrinted // Optional: for pretty printed JSON
                let jsonData = try encoder.encode(schedulesDaysArr)
                params.setValue(convertDataToJSON(data: jsonData as NSData), forKey: "data")
                
            } catch {
                print("Error encoding JSON: \(error)")
            }
            
            APIServices.shared.postScheduleApi(parameters: params as! [String : Any]) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.alertMessage = response?.message ?? ""
                    self?.errorMessage = response?.message ?? ""
                    self?.isLoading = false
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.alertMessage = failureMsg
                    self?.errorMessage = failureMsg
                    self?.isLoading = false
                    self?.showingAlert = true
                }
            }
            
            
            
            //            do {
            //
            //                //Convert to Data
            //                let jsonData = try JSONSerialization.data(withJSONObject: self.schedulesDaysArr, options: JSONSerialization.WritingOptions.prettyPrinted)
            //
            //                //Convert back to string. Usually only do this for debugging
            //                if let JSONString = String(data: jsonData, encoding: String.Encoding.utf8) {
            //                   print(JSONString)
            //                }
            //
            //                //In production, you usually want to try and cast as the root data structure. Here we are casting as a dictionary. If the root object is an array cast as [Any].
            //                var json = try JSONSerialization.jsonObject(with: jsonData, options: JSONSerialization.ReadingOptions.mutableContainers) as? [String: Any]
            //
            //
            //            } catch {
            ////                print(error.description)
            //            }
            
            
            
            
            
            
            //            APIServices.shared.postScheduleApi(parameters: self.schedulesDaysArr) { result in
            //                print(result)
            //            } failure: { failureMsg in
            //                print()
            //            }
            
            
            
            //            var itemsArray : [String : Any] = array.compactMap{ Item(dictionary: $0) }
            
            
            
            //            let nsdict : NSDictionary = self.schedulesDaysArr
            
            //            APIServices.shared.postScheduleApi(parameters: self.schedulesDaysArr as [String : Any]) { result in
            //                <#code#>
            //            } failure: { failureMsg in
            //                <#code#>
            //            }
            
            //            getScheduleApi { result in
            //                self.schedulesDaysArr = result?.data ?? []
            //            } failure: { failureMsg in
            
        }
        
    }
    
    
    func convertDataToJSON(data: NSData) -> AnyObject? {
        do {
            return try JSONSerialization.jsonObject(with: (data as Data)) as Any as AnyObject
        } catch let myJSONError {
            print(myJSONError)
        }
        return nil
    }
    
    //    // Convert from JSON to nsdata
    //    func jsonToNSData(json: AnyObject) -> NSData?{
    //        do {
    //            return try NSJSONSerialization.dataWithJSONObject(json, options: NSJSONWritingOptions.PrettyPrinted)
    //        } catch let myJSONError {
    //            print(myJSONError)
    //        }
    //        return nil;
    //    }
    
    
    
}

struct GetScheculesResponse: Codable {
    var data: [SchedulesDataModel]?
    var message : String?
    var status : Bool?
    var statusCode : Int?
}

struct SchedulesDataModel: Codable {
    let day_id: Int?
    let day_name: String?
    var day_on: Bool
    var schedules: [SchedulesInnerDataModel]
}



struct SchedulesInnerDataModel: Codable {
    let id: Int?
    let supplier_id: Int?
    let day_id: Int?
    var availability: Bool
    var start_time: String?
    var end_time: String?
    
    var start_date = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date()) ?? Date.now
    var end_date = Calendar.current.date(bySettingHour: 23, minute: 59, second: 0, of: Date()) ?? Date.now
}

struct SchedulesInnerDataModelUpdated: Codable {
    let id: Int?
    let supplier_id: Int?
    let day_id: Int?
    var availability: Bool
    let start_time: String?
    let end_time: String?
    var start_date = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date()) ?? Date.now
    var end_date = Calendar.current.date(bySettingHour: 23, minute: 59, second: 0, of: Date()) ?? Date.now
    
    var dateClosedRange: ClosedRange<Date> = {
        let startDate = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date())!
        let endDate = Calendar.current.date(bySettingHour: 23, minute: 59, second: 59, of: Date())!
        return startDate...endDate
    }()
    
}



