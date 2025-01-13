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
    
    private let startDate = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date()) ?? Date.now
    private let endDate = Calendar.current.date(bySettingHour: 23, minute: 59, second: 0, of: Date()) ?? Date.now
    
    func validation() -> Bool {
        var status: Bool = false
        var daySelected = false
        var allAvailabilityDayScheduleSelectedArr: [Bool] = []
        var allAvailabilityDayScheduleSelected = false
        var invaledTime = false
        
        allAvailabilityDayScheduleSelectedArr.removeAll()
        for i in 0..<schedulesDaysArr.count {
            if schedulesDaysArr[i].day_on {
                daySelected = true
                var scheduleSelected = false
                for j in 0..<schedulesDaysArr[i].schedules.count {
                    if schedulesDaysArr[i].schedules[j].availability {
                        debugPrint("validate time when availability on")
                        scheduleSelected = true
//                        if schedulesDaysArr[i].schedules[j].start_date == startDate && schedulesDaysArr[i].schedules[j].end_date == endDate {
//                            invaledTime = true
//                        }
                        if schedulesDaysArr[i].schedules[j].start_date > schedulesDaysArr[i].schedules[j].end_date {
                            invaledTime = true
                        }
                    } else {
                        debugPrint("validate time when availability off")
//                        if schedulesDaysArr[i].schedules[j].start_date == startDate && schedulesDaysArr[i].schedules[j].end_date == endDate {
//                            invaledTime = true
//                        }
                        if schedulesDaysArr[i].schedules[j].start_date > schedulesDaysArr[i].schedules[j].end_date {
                            invaledTime = true
                        }
                    }
                }
                allAvailabilityDayScheduleSelectedArr.append(scheduleSelected)
            }
        }
        
//        allAvailabilityDayScheduleSelected = allAvailabilityDayScheduleSelectedArr.contains(true)
        allAvailabilityDayScheduleSelected = allAvailabilityDayScheduleSelectedArr.compactMap({ $0 == true ? nil : $0 }).count > 0 ? false : true
        
        if allAvailabilityDayScheduleSelected == false {
            alertMessage = LocalizedAlertText.At_least_one_time_schedule_required_in_the_available_day.localized()
        } else if invaledTime == true {
            alertMessage = LocalizedAlertText.start_time_must_be_before_end_time.localized()
        } else {
            status = true
        }
        
        showingAlert = !status
        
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
                
                scheduleInsideArrayObject.schedules.append(SchedulesInnerDataModel.init(id: 0, day_id: scheduleInsideArrayObject.day_id, availability: true, start_time: "00:00", end_time: "00:00"))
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
//                alertMessage = "start date should less than end date"
                alertMessage = LocalizedText.start_time_should_be_less_than_end_time.localized()
                showingAlert = true
                return
            }
        }
        
        if scheduleInsideArrayObject.day_on == true {
            scheduleInsideArrayObject.schedules.append(SchedulesInnerDataModel.init(id: 0, day_id: scheduleInsideArrayObject.day_id, availability: true, start_time: "00:00", end_time: "00:00"))
            self.schedulesDaysArr[mainIndex] = scheduleInsideArrayObject
            
        }
    }
    
    func removeInsideScheduleIn(mainIndex:Int, indexInside : Int) {
        self.schedulesDaysArr[mainIndex].schedules.remove(at: indexInside)
    }
    
    func postScheduleData(compilation: @escaping(_ status:Bool) -> Void){
        Task {
            var params = NSMutableDictionary()
            do {
                let encoder = JSONEncoder()
                encoder.outputFormatting = .prettyPrinted // Optional: for pretty printed JSON
                let jsonData = try encoder.encode(schedulesDaysArr)
                params.setValue(convertDataToJSON(data: jsonData as NSData), forKey: "data")
                
            } catch {
                print("Error encoding JSON: \(error)")
                alertMessage = "Error encoding JSON: \(error)"
                errorMessage = "Error encoding JSON: \(error)"
                isLoading = false
                DispatchQueue.main.async {
                    compilation(false)
                }
            }
            print("schedule params: \(params)")
            self.isLoading = true
            APIServices.shared.postScheduleApi(parameters: params as! [String : Any]) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.alertMessage = response?.message ?? ""
                    self?.errorMessage = response?.message ?? ""
                    self?.isLoading = false
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.alertMessage = failureMsg
                    self?.errorMessage = failureMsg
                    self?.isLoading = false
                }
                compilation(false)
            }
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
    
}
