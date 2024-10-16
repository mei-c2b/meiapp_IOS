//
//  ChooseServiceViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 14/10/24.
//

import Foundation

class ChooseServiceViewModel: ObservableObject {
    @Published var services: [PortfolioItem] = []
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var chooseService = ChooseServiceModel()
    @Published var selectedServiceDate: Date?
    @Published var minimumPrice: Double = 0.0
    
    func callSupplierServicesApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        Task {
            APIServices.shared.callSupplierServicesApi(supplierID: supplierID, limit: 100, page: 0) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        self?.services = response?.data ?? []
                    }
                    compilation(response?.statusCode == 200)
                }
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                    compilation(false)
                }
            }

        }
    }
    
    func updateQuantity(_ index: Int, quantity: String) {
        if index < services.count {
            services[index].selectedQuantity = (Int(quantity) ?? 0)
            services[index].selectedQuantityString = quantity
        } else {
            debugPrint("service index not found!")
        }
    }
    
    func incrementQuantity(_ index: Int) {
        if index < services.count {
            services[index].selectedQuantity += 1
            services[index].selectedQuantityString = "\(services[index].selectedQuantity)"
        } else {
            debugPrint("service index not found!")
        }
    }
    
    func decrimentQuantity(_ index: Int) {
        if index < services.count {
            if services[index].selectedQuantity > 0 {
                services[index].selectedQuantity -= 1
                services[index].selectedQuantityString = "\(services[index].selectedQuantity)"
            }
        } else {
            debugPrint("service index not found!")
        }
    }
    
    func validate() -> Bool {
        var status: Bool = false
        calculatePrice()
        if chooseService.supplierID == nil {
            errorMessage = "suppler id is required"
        } else if chooseService.totalPrice == 0.0 {
            errorMessage = "please select one item"
        } else if chooseService.totalPrice < minimumPrice {
            errorMessage = "minimum price \(minimumPrice) required"
        } else if selectedServiceDate == nil {
            errorMessage = LocalizedText.select_a_date.localized()
        } else {
            status = true
        }
        showAlert = !status
        return status
    }
    
    func calculatePrice() {
        chooseService.totalPrice = 0.0
        var bookingItems: [BookingItem] = []
        var totalPrice: Double = 0.0
        for i in 0..<services.count {
            if services[i].selectedQuantity > 0 {
                let item = BookingItem(supplierItemID: services[i].id!, itemPrice: services[i].item_price!, itemUnit: services[i].item_unit!, quantity: services[i].selectedQuantity, hours: services[i].hours, minutes: services[i].mintues)
                bookingItems.append(item)
                totalPrice += (item.itemPrice * Double(item.quantity))
            } else if services[i].hours > 0 || services[i].mintues > 0 {
                let item = BookingItem(supplierItemID: services[i].id!, itemPrice: services[i].item_price!, itemUnit: services[i].item_unit!, quantity: services[i].item_quantity!, hours: services[i].hours, minutes: services[i].mintues)
                
                totalPrice += (item.itemPrice * Double(item.hours))+((item.itemPrice * Double(item.minutes))/2)
                
                bookingItems.append(item)
            }
        }
        chooseService.totalPrice = totalPrice
        chooseService.bookingItems = bookingItems
        
        
        
//        if chooseService.bookingItems != nil {
//            chooseService.totalPrice = chooseService.bookingItems!.reduce(0, { x, y in x + y.itemPrice })
//        }
        
//        chooseService.additionalFee = services
    }
}

