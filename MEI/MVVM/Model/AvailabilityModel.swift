//
//  AvailabilityModel.swift
//  MEI
//
//  Created by Visions  IOS on 17/07/24.
//

import Foundation

struct Availability {
    
    let id: String
    let day: String
    let status: Bool
    let slots: [Slot]
    
    init(id: String, day: String, status: Bool, slots: [Slot]) {
        self.id = id
        self.day = day
        self.status = status
        self.slots = slots
    }
   
}

struct Slot {
    
    let id: String
    let start_time: String
    let end_time: String
    let status: Bool
    let htmlString: String
    
    init(id: String, start_time: String, end_time: String, status: Bool, htmlString: String) {
        self.id = id
        self.start_time = start_time
        self.end_time = end_time
        self.status = status
        self.htmlString = htmlString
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

struct SchedulesInnerDataModel: Codable
{
    let id: Int?
    let day_id: Int?
    var availability: Bool
    var start_time: String?
    var end_time: String?
    
    var start_date = Calendar.current.date(bySettingHour: 0, minute: 0, second: 0, of: Date()) ?? Date.now
    var end_date = Calendar.current.date(bySettingHour: 23, minute: 59, second: 0, of: Date()) ?? Date.now
    
    init(id: Int, day_id: Int?, availability: Bool, start_time: String, end_time: String) {
        self.id = id;
        self.day_id = day_id;
        self.availability = availability;
        self.start_time = start_time;
        self.end_time = end_time;
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.day_id = try container.decodeIfPresent(Int.self, forKey: .day_id)
       
        self.availability = try (container.decode(Int.self, forKey: .availability)) == 1 ? true : false
        self.start_time = try container.decodeIfPresent(String.self, forKey: .start_time)
        self.end_time = try container.decodeIfPresent(String.self, forKey: .end_time)
        
        let startTimeArr: [String] = (self.start_time ?? "0:0").components(separatedBy: ":")
        let convertedStartTimeArr: [Int] = startTimeArr.map({ Int($0) ?? 0 })
        self.start_date = Calendar.current.date(bySettingHour: convertedStartTimeArr.first ?? 0, minute: convertedStartTimeArr.last ?? 0, second: 0, of: Date()) ?? Date.now
        
        let endTimeArr: [String] = (self.end_time ?? "23:59").components(separatedBy: ":")
        let convertedEndTimeArr: [Int] = endTimeArr.map({ Int($0) ?? 0 })
        self.end_date = Calendar.current.date(bySettingHour: convertedEndTimeArr.first ?? 23, minute: convertedEndTimeArr.last ?? 59, second: 0, of: Date()) ?? Date.now
    }
}

struct SchedulesInnerDataModelUpdated: Codable {
    let id: Int?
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
