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
//    @Published var minRange: Double = Constant.supplierListFilterMinPrice
//    @Published var maxRange: Double = Constant.supplierListFilterMaxPrice
    @Published var doubleValue: [CGFloat] = [Constant.supplierListFilterMinPrice, Constant.supplierListFilterMaxPrice]
    @State var selectedOption: String?
    @Published var rating: Double = 0.0
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    @Published var organization: String?
    @Published var organizationIndex: Int?
    @Published var organizationId: Int?
    @Published var selectionOrganizationString: [String] = []
    @Published var selectionOrganization: [Organization] = []
    
    @Published var regions: [Region] = []
    @Published var selectedRegion: Region?
    @Published var countries: [Country] = []
    
    //new added filter
    @Published var gender: String?
    @Published var genderIndex: Int?
    
    func fetchOrganizations(countryName: String, compilation: @escaping (_ status: Bool)  -> Void) {
        self.isLoading = true
        
        let newCountryName = countryName == "" ? Prefs.shared.isAddressCountry : countryName
        
        Task {
            APIServices.shared.callOrganizationsApi(country_name: newCountryName) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.selectionOrganization = response?.data ?? []
                        self?.selectionOrganizationString = (self?.selectionOrganization ?? []).map({ $0.org_name ?? ""})
                        if let id = self?.organizationId {
                            self?.updateOrganization(id: id)
                        }
                        print("selectionOrganizationString: \(self?.selectionOrganizationString ?? [])")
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
    
}

//MARK: Function
extension ServiceSupplierFilterViewModel {
    
    func updateOrganization(id: Int) {
        organizationId = id
        if (organization ?? "").isEmpty && selectionOrganization.count > 0 {
            if let index: Int = selectionOrganization.firstIndex(where: ({ $0.id == id })) {
                organization = selectionOrganization[index].org_name
                organizationIndex = index
            }
        }
    }
    
    func toggleSelectAll() {
                    if let region = selectedRegion {
                        if let index: Int = regions.firstIndex(where: ({ $0.id == region.id })) {
                            let isSelectedCount = (countries.compactMap({ $0.isSelected ? $0 : nil })).count
                            if countries.count == isSelectedCount {
                                countries = countries.map { var country = $0; country.isSelected = false; return country }
                                selectAll = false
                            } else {
                                countries = countries.map { var country = $0; country.isSelected = true; return country }
                                selectAll = true
                            }
                            regions[index].nationalities = countries
                            regions[index].totalCountryCount = (countries.compactMap({ $0.isSelected ? $0 : nil })).count
                            print("selected region index updated with total count: \(regions[index].totalCountryCount)")
                        } else {
                            print("selected region index not found")
                        }
                    } else {
                        print("selected region not found")
                    }
                }
    
    func updateCountryDetail() {
        if let region = selectedRegion {
            if let index: Int = regions.firstIndex(where: ({ $0.id == region.id })) {
                regions[index].nationalities = countries
                regions[index].totalCountryCount = (countries.compactMap({ $0.isSelected ? $0 : nil })).count
                print("selected region index updated with total count: \(regions[index].totalCountryCount)")
                if regions[index].nationalities?.count == regions[index].totalCountryCount {
                    selectAll = true
                } else {
                    selectAll = false
                }
            } else {
                print("selected region index not found")
            }
        } else {
            print("selected region not found")
        }
    }
    
    func selectNationality(_ region: Region) {
        selectedRegion = region
        countries = region.nationalities ?? []
        let selectedCountriesCount = countries.compactMap({ $0.isSelected ? $0 : nil }).count
        selectAll = selectedCountriesCount == countries.count
    }
    
    func loadPreviousFilterNationalitySelection(_ filter: [Region]) {
        print("filter region count: \(filter.count)")
        for selectedRegion in filter {
            if let regionIndex: Int = regions.firstIndex(where: ({ $0.id == selectedRegion.id })) {
                print("region match at regionIndex: \(regionIndex)")
                var totalCount: Int = 0
                for selectedCountry in (selectedRegion.nationalities ?? []) {
                    if let countryIndex: Int = (regions[regionIndex].nationalities ?? []).firstIndex(where: ({ $0.id == selectedCountry.id })) {
                        print("nationality match at countryIndex: \(countryIndex)")
                        print("nationality selected: \(selectedCountry.isSelected)")
//                        if selectedCountry.isSelected {
                            regions[regionIndex].nationalities![countryIndex].isSelected = true
                            totalCount += 1
                            print("nationalities updated at region_index: \(regionIndex), county_index: \(countryIndex)")
//                        }
                    }
                }
                regions[regionIndex].totalCountryCount = totalCount
                print("total value before region: \( regions[regionIndex].totalCountryCount)")
            }
        }
    }
    
    func reset() {
        selectAll = false
        countries = []
        rating = 0.0
//        minRange = Constant.supplierListFilterMinPrice
//        maxRange = Constant.supplierListFilterMaxPrice
        doubleValue = [Constant.supplierListFilterMinPrice,Constant.supplierListFilterMaxPrice]
        organization = nil
        regions = []
        selectedRegion = nil
        gender = nil
        genderIndex = nil
        Prefs.shared.filterSuppliers = FilterSuppliers(rating: 0.0, minPrice: 0.0, maxPrice: 2000.0, organization: nil, region: [], genderTag: nil)
    }
    
    func appliedValues() -> (Double,Double,Double,Organization?,[Region],Int?) {
        var organizationValue: Organization?
        if let index = organizationIndex, selectionOrganization.count > index {
            organizationValue = selectionOrganization[index]
        }
//        let regionValue = arrSelectedRegion
        let regionValue: [Region] = (regions.compactMap({ $0.totalCountryCount > 0 ? $0 : nil }))
        
        var newRegionValue: [Region] = []
        for index in 0..<regionValue.count {
            var tempRegion = regionValue[index]
            var tempNationalities: [Country] = []
            if let nation = regionValue[index].nationalities {
                tempNationalities = nation.compactMap({ $0.isSelected ? $0 : nil })
            }
            tempRegion.nationalities = tempNationalities
            newRegionValue.append(tempRegion)
        }
        print(newRegionValue)
        
   
        return (preciseRound(rating, precision: .tenths), preciseRound(doubleValue[0], precision: .hundredths), preciseRound(doubleValue[1], precision: .hundredths), organizationValue, newRegionValue, genderIndex)
    }
    
    func setGenderByTag(_ tag: Int?) {
        switch tag {
        case 0:
            self.genderIndex = 0
            self.gender = LocalizedText.male.localized()
        case 1:
            self.genderIndex = 1
            self.gender = LocalizedText.female.localized()
        case 2:
            self.genderIndex = 2
            self.gender = LocalizedText.not_identified.localized()
        default:
            self.genderIndex = nil
            self.gender = nil
        }
    }
    
}
