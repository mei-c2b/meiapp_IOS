//
//  ServiceSupplierFilterViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 14/08/24.
//

import SwiftUI

class ServiceSupplierFilterViewModel: ObservableObject {
    @Published var selectAll:Bool = false
    let rangeValue: ClosedRange<Double> = Constant.supplierListFilterMinPrice...Constant.supplierListFilterMaxPrice
    @Published var minRange: Double = Constant.supplierListFilterMinPrice
    @Published var maxRange: Double = Constant.supplierListFilterMaxPrice
    @State var selectedOption: String?
    @Published var rating: Double = 0.0
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var organization: String?
    @Published var organizationIndex: Int?
    @Published var organizationId: Int?
    @Published var selectionOrganizationString: [String] = []
    @Published var selectionOrganization: [Organization] = []
    @Published var selectedRegion: Region?
    @Published var selectedCountry: [Country] = []
    @Published var countries: [Country] = []
    @Published var regions: [Region] = []
     
    func fetchOrganizations(countryName: String, compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callOrganizationsApi(country_name: countryName) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.selectionOrganization = response?.data ?? []
                        self?.selectionOrganizationString = (self?.selectionOrganization ?? []).map({ $0.org_name ?? ""})
                        if let id = self?.organizationId {
                                self?.updateOrganization(id: id)
                        }
                        print("selectionOrganizationString: \(self?.selectionOrganizationString)")
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                }
                compilation(false)
            }
        }
    }
    
    func fetchRegions(compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        Task {
            APIServices.shared.callRegoinsApi() { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.regions = response?.data ?? []
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = error
                }
                compilation(false)
            }
        }
    }
    
    func updateOrganization(id: Int) {
        organizationId = id
        if (organization ?? "").isEmpty && selectionOrganization.count > 0 {
            if let index: Int = selectionOrganization.firstIndex(where: ({ $0.id == id })) {
                organization = selectionOrganization[index].org_name
                organizationIndex = index
            }
        }
    }
    
    func updateCountryList() {
        countries = selectedRegion?.nationalities ?? []
        selectedCountry = []
        selectAll = false
    }
    
    func toggleCountry(_ item: Country) {
        if isCountrySelected(item) {
            removeItemCountry(item)
        } else {
            addItemCountry(item)
        }
    }
    
    private func removeItemCountry(_ item: Country) {
        self.selectedCountry.removeAll { value in
            value.id == item.id
        }
        self.updateSelectAllCountry()
    }
    
    private func addItemCountry(_ item: Country) {
        self.selectedCountry.append(item)
        self.updateSelectAllCountry()
    }
    
    private func updateSelectAllCountry() {
        selectAll = selectedCountry.count == countries.count
    }
    
    func toggleSelectAll() {
        if selectedCountry.count == countries.count {
            selectedCountry.removeAll()
        } else {
            selectedCountry.removeAll()
            for item in countries {
                selectedCountry.append(item)
            }
        }
        self.updateSelectAllCountry()
    }
    
    func isCountrySelected(_ item: Country) -> Bool {
        var values: [Bool] = selectedCountry.compactMap({ value in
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
        selectedCountry = []
        countries = []
        selectedRegion = nil
        minRange = Constant.supplierListFilterMinPrice
        maxRange = Constant.supplierListFilterMaxPrice
        organization = nil
        
    }
    
    func appliedValues() -> (Double,Double,Double,Organization?,Region?) {
        var organizationValue: Organization?
        if let index = organizationIndex, selectionOrganization.count > index {
            organizationValue = selectionOrganization[index]
        }
        var regionValue: Region?
        if let tempRegion = selectedRegion, selectedCountry.count > 0 {
            regionValue = Region(id: tempRegion.id, region_name: tempRegion.region_name, description: tempRegion.description, countries: selectedCountry)
        }
        
        return (preciseRound(rating, precision: .tenths), preciseRound(minRange, precision: .hundredths), preciseRound(maxRange, precision: .hundredths), organizationValue, regionValue)
    }
    
}
