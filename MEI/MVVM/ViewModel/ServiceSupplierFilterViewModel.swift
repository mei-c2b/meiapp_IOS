//
//  ServiceSupplierFilterViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 14/08/24.
//

import SwiftUI

struct FilterItemList: Equatable {
    let id: String
    let item : String
    
    init(id: String, item: String) {
        self.id = id
        self.item = item
    }
}

class ServiceSupplierFilterViewModel: ObservableObject {
    @Published var nationalityArray: [FilterItemList] = []
    @Published var states: [FilterItemList] = []
    @Published var selectedStates: [FilterItemList] = []
    @Published var selectedNationality: FilterItemList?
    @Published var selectAll:Bool = false
    
    let rangeValue: ClosedRange<Double> = 0...200
    @Published var minRange: Double = 20
    @Published var maxRange: Double = 80
    @Published var selectedOrganization: String?
    @Published var selectedOrganizationIndex: Int?
    @State var selectedOption: String?
    @Published var rating: Double = 0.0
    
    
    
    var europeCapitals: [FilterItemList] = [
        FilterItemList(id: "0", item: "Liechtenstein"),
        FilterItemList(id: "1", item: "Monaco"),
        FilterItemList(id: "2", item: "San Marino"),
        FilterItemList(id: "3", item: "Holy See"),
        FilterItemList(id: "4", item: "Belgium"),
        FilterItemList(id: "5", item: "Sweden"),
        FilterItemList(id: "6", item: "Portugal"),
    ]
    var asiaCapitals: [FilterItemList] = [
        FilterItemList(id: "0", item: "Liechtenstein"),
        FilterItemList(id: "1", item: "Monaco"),
        FilterItemList(id: "2", item: "San Marino"),
        FilterItemList(id: "5", item: "Sweden"),
        FilterItemList(id: "6", item: "Portugal")
    ]
    var africaCapitals: [FilterItemList] = [
        FilterItemList(id: "0", item: "Liechtenstein"),
        FilterItemList(id: "1", item: "Monaco"),
        FilterItemList(id: "2", item: "San Marino"),
        FilterItemList(id: "3", item: "Holy See"),
        FilterItemList(id: "4", item: "Belgium")
    ]
    var oceanaCapitals: [FilterItemList] = [
        FilterItemList(id: "4", item: "Belgium"),
        FilterItemList(id: "5", item: "Sweden"),
        FilterItemList(id: "6", item: "Portugal")
    ]
    
    func fetchNationality() {
        nationalityArray = [
            FilterItemList(id: "0", item: "Europe"),
            FilterItemList(id: "1", item: "Asia"),
            FilterItemList(id: "2", item: "Africa"),
            FilterItemList(id: "3", item: "Oceana")
        ]
    }
    
    
    @State var selectionOrganization = [
           "Private",
           "Goverment",
           "Private Limited"
       ]
    
    func updateStateList() {
        guard let selectedNationality = selectedNationality else {
            return
        }
        
        switch selectedNationality.id {
        case "0":
            if states != europeCapitals {
                states = europeCapitals
                selectedStates = []
                selectAll = false
            }
        case "1":
            if states != asiaCapitals {
                states = asiaCapitals
                selectedStates = []
                selectAll = false
            }
        case "2":
            if states != africaCapitals {
                states = africaCapitals
                selectedStates = []
                selectAll = false
            }
        case "3":
            if states != oceanaCapitals {
                states = oceanaCapitals
                selectedStates = []
                selectAll = false
            }
        default:
            states = []
        }
      
        print("states count:",states.count)
    }
    
    func toggleState(_ item: FilterItemList) {
        if isStateSelected(item) {
            removeItemState(item)
        } else {
            addItemState(item)
        }
    }
    
    private func removeItemState(_ item: FilterItemList) {
        self.selectedStates.removeAll { value in
            value.id == item.id
        }
        self.updateSelectAllStatus()
    }
    
    private func addItemState(_ item: FilterItemList) {
        self.selectedStates.append(item)
        self.updateSelectAllStatus()
    }
    
    private func updateSelectAllStatus() {
        selectAll = selectedStates.count == states.count
    }
    
    func toggleSelectAll() {
        if selectedStates.count == states.count {
            selectedStates.removeAll()
        } else {
            selectedStates.removeAll()
            for item in states {
                selectedStates.append(item)
            }
        }
        self.updateSelectAllStatus()
    }
    
    func isStateSelected(_ item: FilterItemList) -> Bool {
        var values: [Bool] = selectedStates.compactMap({ value in
            if value.id == item.id {
                return true
            } else {
                return nil
            }
        })
        return values.first ?? false
    }
    
    func reset() {
        selectAll = false
        selectedStates = []
        states = []
        selectedNationality = nil
        minRange = 20
        maxRange = 80
        selectedOrganization = nil
        
    }
    
}
