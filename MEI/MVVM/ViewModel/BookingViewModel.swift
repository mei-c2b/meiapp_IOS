//
//  BookingViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 15/10/24.
//

import Foundation

class BookingViewModel: ObservableObject {
    @Published var showAlert: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var bookingData = BookingDataModel(booking_id: 0, order_number: "")
    
    
    func callCreateBookingsApi(chooseService: ChooseServiceModel, compilation: @escaping (_ status: Bool) -> Void) {
//        isLoading = true
//        let requestDict = params(request: chooseService)
//        
//        Task {
//            APIServices.shared.callCreateBookingsApi(parameters: requestDict) { response in
//                DispatchQueue.main.async { [weak self] in
//                    self?.errorMessage = response?.message
//                    self?.isLoading = false
//                    if let response = response {
//                        if response.data != nil {
//                            self?.bookingData = response.data!.count > 0 ? response.data![0] : BookingDataModel(booking_id: 0, order_number: "#iosOrder123")
//                        }
//                    }
//                    self?.showAlert = !((response?.statusCode ?? 0) == 200)
//                    compilation((response?.statusCode ?? 0) == 200)
//                }
//            }
//            failure: { error in
//                DispatchQueue.main.async { [weak self] in
//                    self?.errorMessage = error.description
//                    self?.isLoading = false
//                    self?.showAlert = true
//                    compilation(false)
//                }
//                print(error)
//            }
//        }
        
        bookingData = BookingDataModel(booking_id: 0, order_number: "#iosOrder123")
        compilation(true)
    }
    
    private func params(request: ChooseServiceModel) -> [String:Any] {
        var params = [String: Any]()
        
//        var bookings = NSMutableDictionary()
//        do {
//            let encoder = JSONEncoder()
//            encoder.outputFormatting = .prettyPrinted // Optional: for pretty printed JSON
//            let jsonData = try encoder.encode(request.bookingItems)
//            bookings.setValue(APIServices.shared.convertDataToJSON(data: jsonData as NSData), forKey: "booking_items")
//            params["booking_items"] = bookings["booking_items"]
//        } catch {
//            print("Error encoding JSON: \(error)")
//        }
        
        var tempArr = [[String:Any]]()
        for i in 0..<(request.bookingItems ?? []).count {
            var tempDict = [String:Any]()
            tempDict["supplier_item_id"] = request.bookingItems![i].supplierItemID
            tempDict["item_price"] = request.bookingItems![i].itemPrice
            tempDict["item_unit"] = "\(request.bookingItems![i].itemUnit)"
            tempDict["quantity"] = request.bookingItems![i].quantity
            tempDict["hours"] = request.bookingItems![i].hours
            tempDict["minutes"] = request.bookingItems![i].minutes
            tempArr.append(tempDict)
        }
        params["booking_items"] = tempArr
        
        params["supplier_id"] = request.supplierID
        params["booking_date_time"] = request.bookingDateTime
        params["is_delivery"] = request.isDelivery
        params["booking_address"] = request.bookingAddress ?? ""
        params["booking_address_additional_direction"] = request.bookingAddressAdditionalDirection ?? ""
        params["additional_fee"] = request.additionalFee
        params["discount"] = request.discount
        params["total_price"] = request.totalPrice
        params["additional_fee_reason"] = request.additionalFeeReason
        params["booking_additional_information"] = request.bookingAdditionalInformation
        params["payment_mode"] = request.paymentMode
        params["latitude"] = request.latitude == 0 ? "" : "\(request.latitude)"
        params["longitude"] = request.longitude == 0 ? "" : "\(request.longitude)"
        params["city"] = request.city ?? ""
        params["apartment_zone"] = request.apartmentZone ?? ""
       
        return params
    }
    
}
