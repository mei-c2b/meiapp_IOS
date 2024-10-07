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
    
//    func fetchAvailability() {
//
//        var slots: [Slot] = [
//            Slot(id: "1", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "2", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "3", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "4", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "5", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "6", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
//        ]
//        var slots1: [Slot] = [
//            Slot(id: "7", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "8", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "9", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "0", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "11", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "21", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
//        ]
//        var slots2: [Slot] = [
//            Slot(id: "22", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "34", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "35", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "4", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "36", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "37", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
//        ]
//        var slots3: [Slot] = [
//            Slot(id: "38", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
//        ]
//        var slots4: [Slot] = [
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
//        ]
//        var slots5: [Slot] = [
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
//        ]
//        var slots6: [Slot] = [
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
//            Slot(id: "cdscs", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
//        ]
//        
//        actualSlotSchedules = [
//            Availability.init(id: "123", day: LocalizedText.sunday.localized(), status: true, slots: slots),
//            Availability.init(id: "234", day: LocalizedText.monday.localized(), status: true, slots: slots1),
//            Availability.init(id: "345", day: LocalizedText.tuesday.localized(), status: true, slots: slots2),
//            Availability.init(id: "456", day: LocalizedText.wednesday.localized(), status: true, slots: slots3),
//            Availability.init(id: "567", day: LocalizedText.thursday.localized(), status: true, slots: slots4),
//            Availability.init(id: "678", day: LocalizedText.friday.localized(), status: true, slots: slots5),
//            Availability.init(id: "789", day: LocalizedText.saturday.localized(), status: true, slots: slots6)
//        ]
//        slotSchedules = actualSlotSchedules
//    }
    
    func getSchedulesApiHit(){
        Task {
            APIServices.shared.getScheduleApi { result in
                self.schedulesDaysArr = result?.data ?? []
            } failure: { failureMsg in
                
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
    
    
    func addInsideScheduleIn(mainIndex:Int) {
            var scheduleInsideArrayObject = self.schedulesDaysArr[mainIndex]
            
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
            
            var mutableArray = NSMutableArray()
            mutableArray.addObjects(from: self.schedulesDaysArr)
//            self.schedulesDaysArr
            

//            var somedict : [String : Any] = [:]
//            somedict["data"] = mutableArray
//            somedict.setValue(self.schedulesDaysArr, forKey: "date")

            
            var somedict : [String : Any] = [:]
            somedict["data"] = schedulesDaysArr[0]

//
//            do {
//                  let encoder = JSONEncoder()
//                  encoder.outputFormatting = .prettyPrinted // Optional: for pretty printed JSON
//                  let jsonData = try encoder.encode(schedulesDaysArr)
//                  // Convert jsonData to String for easier reading (optional)
//                  if var jsonString = String(data: jsonData, encoding: .utf8) {
////                      print(jsonString as NSDictionary)
//                      let dict = self.convertToDictionary(text: jsonString)
//
//                      jsonString =  jsonString.replacingOccurrences(of: "true", with: "1")
//                      jsonString =  jsonString.replacingOccurrences(of: "false", with: "0")
//                      
////                      print("final param is \(dict)")
//                      somedict["data"] = jsonString
//                  }
//                } catch {
//                  print("Error encoding JSON: \(error)")
//                }
            
            
            APIServices.shared.postScheduleApi(parameters: somedict) { result in
                           print(result)
                       } failure: { failureMsg in
                           print()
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
    
    func convertToDictionary(text: String) -> [String: Any]? {
        if let data = text.data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            } catch {
                print(error.localizedDescription)
            }
        }
        return nil
    }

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
    let start_time: String?
    let end_time: String?
    
    var startDate : Date?
    var endDate : Date?
    
}
