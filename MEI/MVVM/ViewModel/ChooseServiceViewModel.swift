//
//  ChooseServiceViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 14/10/24.
//

import Foundation
import Combine

class ChooseServiceViewModel: ObservableObject {
    @Published var services: [PortfolioItem] = []
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var chooseService = ChooseServiceModel()
    @Published var selectedServiceDate: Date?
    @Published var minimumPrice: Double = 0.0
    @Published var isDeliveryAtYourAddress: Bool = false
    private var limit: Int = 10
    private var page: Int = 0
    private var total : Int = 0
    private var loadMoreData : Bool = false
    private var totalSelectedItem : Int = 0
   
    // MARK: - Properties for cancellation of async tasks (if needed)
       private var cancellables = Set<AnyCancellable>() // If you are using Combine
       private var task: Task<Void, Never>? // To hold reference for async tasks if needed
    
    func callSupplierServicesApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        DispatchQueue.main.async { [weak self] in
            self?.isLoading = true
        }
        // Cancel any previous async task (if needed)
        task?.cancel()
        page = 0
        task = Task {
//            APIServices.shared.callSupplierServicesApi(supplierID: supplierID, limit: 100, page: 0) { response in
            APIServices.shared.callSupplierServicesApi(supplierID: supplierID, limit: limit, page: page, requestId: "choose service supplier service api") { response in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = response?.message
                    if response?.statusCode == 200 {
                        var tempData = response?.data ?? []
                        for i in 0..<tempData.count {
                            if tempData[i].item_unit == UnityMeasure.quantity.text {
                                tempData[i].selectedQuantity = 1
                            } else if tempData[i].item_unit == UnityMeasure.hourly.text {
                                tempData[i].hours = 0
                                tempData[i].mintues = 30
                            }
                        }
                        if response?.total != nil {
                            self?.total = (response?.total!)!
                        }
                        self?.services = tempData
                    } else {
                        self?.services.removeAll()
                    }
                }
                compilation(response?.statusCode == 200)
            } failure: { failureMsg in
                DispatchQueue.main.async { [weak self] in
                    self?.isLoading = false
                    self?.errorMessage = failureMsg
                }
                compilation(false)
            }

        }
    }
    
    func loadMoreSupplierServicesApi(supplierID: Int, compilation: @escaping (_ status: Bool) -> Void) {
        if loadMoreData {
            print("load more data already in progress")
        } else {
            if services.count < total {
                isLoading = true
                loadMoreData = true
                page += 1
                // Cancel any previous async task (if needed)
//                task?.cancel()
                
                task = Task {
                    //            APIServices.shared.callSupplierServicesApi(supplierID: supplierID, limit: 100, page: 0) { response in
                    APIServices.shared.callSupplierServicesApi(supplierID: supplierID, limit: limit, page: page, requestId: "load more choose service supplier service api") { response in
                        DispatchQueue.main.async { [weak self] in
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = response?.message
                            if response?.statusCode == 200 {
                                var tempData = response?.data ?? []
                                for i in 0..<tempData.count {
                                    if tempData[i].item_unit == UnityMeasure.quantity.text {
                                        tempData[i].selectedQuantity = 1
                                    } else if tempData[i].item_unit == UnityMeasure.hourly.text {
                                        tempData[i].hours = 0
                                        tempData[i].mintues = 30
                                    }
                                }
                                self?.services += tempData
                            } else {
                                self?.page -= 1
                            }
                        }
                        compilation(response?.statusCode == 200)
                    } failure: { failureMsg in
                        DispatchQueue.main.async { [weak self] in
                            self?.page -= 1
                            self?.isLoading = false
                            self?.loadMoreData = false
                            self?.errorMessage = failureMsg
                        }
                        compilation(false)
                    }
                    
                }
            } else {
                print("already reached to end.")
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
//        if chooseService.supplierID == nil {
//            errorMessage = "suppler id is required"
//        } else 
        if chooseService.totalPrice == 0.0 {
            if totalSelectedItem > 0 {
                errorMessage = LocalizedAlertText.please_enter_the_time_quantity_for_the_selected_items.localized()
            } else {
                errorMessage = LocalizedAlertText.please_select_at_least_one_item_before_proceeding.localized()
            }
//        } else if chooseService.totalPrice < minimumPrice { // not in use discussion with abhishek soni
//            errorMessage = "minimum price \(minimumPrice) required"
//        } else if isDeliveryAtYourAddress == true && selectedServiceDate == nil {
//            errorMessage = LocalizedAlertText.please_select_the_booking_date.localized()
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
        totalSelectedItem = 0
        for i in 0..<services.count {
            if services[i].isSelected {
                totalSelectedItem += 1
                if services[i].selectedQuantity > 0 {
                    let servicePrice : Double = (services[i].item_price! * Double(services[i].selectedQuantity))
                    let item = BookingItem(supplierItemID: services[i].id!, itemPrice: servicePrice, itemUnit: services[i].item_unit!, quantity: services[i].selectedQuantity, hours: services[i].hours, minutes: services[i].mintues) //services[i].item_price!
                    bookingItems.append(item)
//                    totalPrice += (item.itemPrice * Double(item.quantity))
                    totalPrice += servicePrice
                } else if services[i].hours > 0 || services[i].mintues > 0 {
                    let servicePrice : Double = (services[i].item_price! * Double(services[i].hours))+((services[i].item_price!/60) * 30)
                    let item = BookingItem(supplierItemID: services[i].id!, itemPrice: servicePrice, itemUnit: services[i].item_unit!, quantity: services[i].item_quantity!, hours: services[i].hours, minutes: services[i].mintues) // services[i].item_price!
                    
//                    totalPrice += (item.itemPrice * Double(item.hours))+((item.itemPrice/60) * 30)
                    totalPrice += servicePrice
                    
                    bookingItems.append(item)
                }
            }
            
        }
        chooseService.totalPrice = totalPrice
        chooseService.bookingItems = bookingItems
        
        
        
//        if chooseService.bookingItems != nil {
//            chooseService.totalPrice = chooseService.bookingItems!.reduce(0, { x, y in x + y.itemPrice })
//        }
        
//        chooseService.additionalFee = services
    }
    
    func cancelSupplierServicesApi() {
        APIManager.shared.cancelRequest(withRequestId: "chooser service supplier service api")
    }
    
    // MARK: - Deinit Method for Manual Cleanup
        deinit {
            // Cancel any ongoing async task or subscription when the view model is deallocated
            task?.cancel()
            cancellables.removeAll() // Remove any Combine subscriptions if they exist
            print("ChooseServiceViewModel has been deallocated")
        }
}

