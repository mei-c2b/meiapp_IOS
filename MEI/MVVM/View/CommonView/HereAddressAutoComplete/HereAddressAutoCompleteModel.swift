//
//  HereAddressAutoCompleteModel.swift
//  MEI
//
//  Created by Visions  IOS on 04/12/24.
//

import Foundation

//MARK: Here AutoComplete
struct HereAutoCompleteItem: Codable {
    let items: [HereAutoCompleteItemDetail]
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.items = try container.decode([HereAutoCompleteItemDetail].self, forKey: .items)
    }
}

struct HereAutoCompleteItemDetail: Codable {
    let title: String
    let id: String
    let language: String
    let resultType: String
    let localityType: String
//    let administrativeAreaType: String
    let address: HereAutoCompleteItemAddress
//    let highlights: HereAutoCompleteItemHighlights
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.title = try container.decode(String.self, forKey: .title)
        self.id = try container.decode(String.self, forKey: .id)
        self.language = try container.decode(String.self, forKey: .language)
        self.resultType = try container.decode(String.self, forKey: .resultType)
        self.localityType = try String(container.decodeIfPresent(String.self, forKey: .localityType) ?? "")
//        self.administrativeAreaType = try String(container.decodeIfPresent(String.self, forKey: .administrativeAreaType) ?? "")
        self.address = try container.decode(HereAutoCompleteItemAddress.self, forKey: .address)
//        self.highlights = try container.decode(HereAutoCompleteItemHighlights.self, forKey: .highlights)
    }
}


struct HereAutoCompleteItemAddress: Codable {
    let label: String
    let countryCode: String
    let countryName: String
    let stateCode: String
    let state: String
    let district: String
    let county: String
    let city: String
    let postalCode: String
    let street: String
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.label = try container.decode(String.self, forKey: .label)
        self.countryCode = try container.decode(String.self, forKey: .countryCode)
        self.countryName = try container.decode(String.self, forKey: .countryName)
        if container.contains(.stateCode) {
            self.stateCode = try container.decode(String.self, forKey: .stateCode)
        } else {
            self.stateCode = ""
        }
        if container.contains(.state) {
            self.state = try container.decode(String.self, forKey: .state)
        } else {
            self.state = ""
        }
        if container.contains(.district) {
            self.district = try container.decode(String.self, forKey: .district)
        } else {
            self.district = ""
        }
        if container.contains(.county) {
            self.county = try String(container.decode(String?.self, forKey: .county) ?? "")
        } else {
            self.county = ""
        }
        if container.contains(.city) {
            self.city = try String(container.decode(String?.self, forKey: .city) ?? "")
        } else {
            self.city = ""
        }
        if container.contains(.postalCode) {
            //        if let pc = try container.decodeIfPresent(Int.self, forKey: .postalCode) {
            //            self.postalCode = String(pc)
            //        } else {
            self.postalCode = try String(container.decodeIfPresent(String.self, forKey: .postalCode) ?? "")
            //        }
        } else {
            self.postalCode = ""
        }
        if container.contains(.street) {
            self.street = try String(container.decodeIfPresent(String.self, forKey: .street) ?? "")
        } else {
            self.street = ""
        }
    }
}

struct HereAutoCompleteItemHighlights: Codable {
    let title: [HereAutoCompleteItemHighlightsTitle]
    let address: HereAutoCompleteItemHighlightsAddress
}

struct HereAutoCompleteItemHighlightsTitle: Codable {
    let start: Int
    let end: Int
}

struct HereAutoCompleteItemHighlightsAddress: Codable {
    let city: [HereAutoCompleteItemHighlightsAddressCity]
    let label: [HereAutoCompleteItemHighlightsAddressLabel]
}

struct HereAutoCompleteItemHighlightsAddressCity: Codable {
    let start: Int
    let end: Int
}

struct HereAutoCompleteItemHighlightsAddressLabel: Codable {
    let start: Int
    let end: Int
}

//MARK: Here Lookup
struct HereLookupResponse {
    let lookup: HereLookup?
    let lookupFailed: HereLookupFailed?
}

struct HereLookup: Codable {
    let title: String
    let id: String
    let language: String
    let resultType: String
    let localityType: String
    let address: HereLookupAddress
    let position: HereLookupPosition
    let mapView: HereLookupMapView
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.title = try container.decode(String.self, forKey: .title)
        self.id = try container.decode(String.self, forKey: .id)
        self.language = try container.decode(String.self, forKey: .language)
        self.resultType = try container.decode(String.self, forKey: .resultType)
        self.localityType = try String(container.decodeIfPresent(String.self, forKey: .localityType) ?? "")
        self.address = try container.decode(HereLookupAddress.self, forKey: .address)
        self.position = try container.decode(HereLookupPosition.self, forKey: .position)
        self.mapView = try container.decode(HereLookupMapView.self, forKey: .mapView)
    }
    
    init() {
        self.title = ""
        self.id = ""
        self.language = ""
        self.resultType = ""
        self.localityType = ""
        self.address = HereLookupAddress()
        self.position = HereLookupPosition(lat: 0.0, lng: 0.0)
        self.mapView = HereLookupMapView(west: 0.0, south: 0.0, east: 0.0, north: 0.0)
    }
}

struct HereLookupFailed: Codable {
    let status: Int
    let title: String
    let cause: String
    let correlationId: String
    let requestId: String
}

struct HereLookupAddress: Codable {
    let label: String
    let countryCode: String
    let countryName: String
    let stateCode: String
    let state: String
    let county: String
    let city: String
    let postalCode: String
    let district: String
    let houseNumber: String
    let street: String
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.label = try container.decode(String.self, forKey: .label)
        self.countryCode = try container.decode(String.self, forKey: .countryCode)
        self.countryName = try container.decode(String.self, forKey: .countryName)
        
        if container.contains(.stateCode) {
            self.stateCode = try container.decode(String.self, forKey: .stateCode)
        } else {
            self.stateCode = ""
        }
        if container.contains(.state) {
            self.state = try container.decode(String.self, forKey: .state)
        } else {
            self.state = ""
        }
        if container.contains(.district) {
            self.district = try container.decode(String.self, forKey: .district)
        } else {
            self.district = ""
        }
        if container.contains(.county) {
            self.county = try String(container.decode(String?.self, forKey: .county) ?? "")
        } else {
            self.county = ""
        }
        if container.contains(.city) {
            self.city = try String(container.decode(String?.self, forKey: .city) ?? "")
        } else {
            self.city = ""
        }
        if container.contains(.postalCode) {
            //        if let pc = try container.decodeIfPresent(Int.self, forKey: .postalCode) {
            //            self.postalCode = String(pc)
            //        } else {
            self.postalCode = try String(container.decodeIfPresent(String.self, forKey: .postalCode) ?? "")
            //        }
        } else {
            self.postalCode = ""
        }
        if container.contains(.street) {
            self.street = try String(container.decodeIfPresent(String.self, forKey: .street) ?? "")
        } else {
            self.street = ""
        }
        
        if container.contains(.houseNumber) {
            self.houseNumber = try String(container.decodeIfPresent(String.self, forKey: .houseNumber) ?? "")
        } else {
            self.houseNumber = ""
        }
        
    }
    
    init() {
        self.label = ""
        self.countryCode = ""
        self.countryName = ""
        self.stateCode = ""
        self.state = ""
        self.county = ""
        self.city = ""
        self.postalCode = ""
        self.district = ""
        self.houseNumber = ""
        self.street = ""
    }
}

struct HereLookupPosition: Codable {
    let lat: Double
    let lng: Double
}

struct HereLookupMapView: Codable {
    let west: Double
    let south: Double
    let east: Double
    let north: Double
}

