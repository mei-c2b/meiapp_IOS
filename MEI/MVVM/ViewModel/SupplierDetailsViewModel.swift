//
//  SupplierDetailsViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import Foundation

class SupplierDetailsViewModel: ObservableObject {
    @Published var actualReviews: [Review] = []
    @Published var reviews: [Review] = []
    @Published var actualQualifications: [Qualification] = []
    @Published var qualifications: [Qualification] = []
    
    @Published var availability: [Availability] = []
    
    let htmlText = """
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00 <br>
        08:00 <span>&#8594;</span> 10:00
        """
    
    private let slottime: String = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. <b>Quisque</b> <i>phasellus</i> <u>finibus</u> <strong>elementum</strong> <em>sollicitudin</em>."
    
    
//    "08:00 <span>&#8594;</span> 10:00 \n 08:00 <span >&#8594;</span> 10:00 \n 08:00 <span >&#8594;</span> 10:00 \n 08:00 <span >&#8594;</span> 10:00"
    
    let exampleHTML = "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. <b>Quisque</b> <i>phasellus</i> <u>finibus</u> <strong>elementum</strong> <em>sollicitudin</em>."
    
    func fetchReview() {
        actualReviews = [
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00"),
           Review(id: "#544564564", image: "profile", message: "test review message", creation_date: "15 Jun 24  |  10:00")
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
}
