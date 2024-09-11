//
//  SupplierSlotScheduleViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 23/07/24.
//

import Foundation

class SupplierSlotScheduleViewModel: ObservableObject {
    @Published var actualSlotSchedules: [Availability] = []
    @Published var slotSchedules: [Availability] = []
    
    private let slottime: String = ""
    
    func fetchAvailability() {

        var slots: [Slot] = [
            Slot(id: "1", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "2", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "3", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "4", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "5", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "6", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots1: [Slot] = [
            Slot(id: "7", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "8", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "9", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "0", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "11", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "21", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots2: [Slot] = [
            Slot(id: "22", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "34", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "35", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "4", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "36", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
            Slot(id: "37", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime)
        ]
        var slots3: [Slot] = [
            Slot(id: "38", start_time: "08:00", end_time: "10:00", status: true, htmlString: slottime),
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
        
        actualSlotSchedules = [
            Availability.init(id: "123", day: LocalizedText.sunday.localized(), status: true, slots: slots),
            Availability.init(id: "234", day: LocalizedText.monday.localized(), status: true, slots: slots1),
            Availability.init(id: "345", day: LocalizedText.tuesday.localized(), status: true, slots: slots2),
            Availability.init(id: "456", day: LocalizedText.wednesday.localized(), status: true, slots: slots3),
            Availability.init(id: "567", day: LocalizedText.thursday.localized(), status: true, slots: slots4),
            Availability.init(id: "678", day: LocalizedText.friday.localized(), status: true, slots: slots5),
            Availability.init(id: "789", day: LocalizedText.saturday.localized(), status: true, slots: slots6)
        ]
        slotSchedules = actualSlotSchedules
    }
}
