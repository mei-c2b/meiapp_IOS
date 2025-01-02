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
//    @Published var address: String = ""
//    @Published var city: String = ""
    @Published var autocompleteAddress: HereLookup?
    @Published var bookingAddress: BookingAddress?
  
    
    func callCreateBookingsApi(chooseService: ChooseServiceModel, compilation: @escaping (_ status: Bool) -> Void) {
        isLoading = true
        let requestDict = params(request: chooseService)
        
        Task {
            APIServices.shared.callCreateBookingsApi(parameters: requestDict) { response in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = response?.message
                    self?.isLoading = false
                    if let response = response {
                        if response.data != nil {
                            self!.bookingData = response.data!.count > 0 ? response.data![0] : BookingDataModel(booking_id: 0, order_number: "#")
                        }
                    }
                    self?.showAlert = !((response?.statusCode ?? 0) == 200)
                    compilation((response?.statusCode ?? 0) == 200)
                }
               
            }
            failure: { error in
                DispatchQueue.main.async { [weak self] in
                    self?.errorMessage = error.description
                    self?.isLoading = false
                    self?.showAlert = true
                    compilation(false)
                }
                print(error)
            }
        }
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
        params["state"] = request.state ?? ""
        params["district"] = request.district ?? ""
        params["address_country"] = request.address_country ?? ""
        
        var bookingAddressParam: [String:String] = [:]
        if autocompleteAddress != nil {
            bookingAddressParam["city"] = autocompleteAddress?.address.city ?? ""
            bookingAddressParam["countryCode"] = autocompleteAddress?.address.countryCode ?? ""
            bookingAddressParam["countryName"] = autocompleteAddress?.address.countryName ?? ""
            bookingAddressParam["county"] = autocompleteAddress?.address.county ?? ""
            bookingAddressParam["district"] = autocompleteAddress?.address.district ?? ""
            bookingAddressParam["label"] = autocompleteAddress?.address.label ?? ""
            bookingAddressParam["postalCode"] = autocompleteAddress?.address.postalCode ?? ""
            bookingAddressParam["state"] = autocompleteAddress?.address.state ?? ""
            bookingAddressParam["stateCode"] = autocompleteAddress?.address.stateCode ?? ""
            params["state"] = autocompleteAddress?.address.state ?? ""
            params["district"] = autocompleteAddress?.address.district ?? ""
            params["address_country"] = autocompleteAddress?.address.countryName ?? ""
        } else if bookingAddress != nil {
            bookingAddressParam["city"] = bookingAddress?.city ?? ""
            bookingAddressParam["countryCode"] = bookingAddress?.countryCode ?? ""
            bookingAddressParam["countryName"] = bookingAddress?.countryName ?? ""
            bookingAddressParam["county"] = bookingAddress?.county ?? ""
            bookingAddressParam["district"] = bookingAddress?.district ?? ""
            bookingAddressParam["label"] = bookingAddress?.label ?? ""
            bookingAddressParam["postalCode"] = bookingAddress?.postalCode ?? ""
            bookingAddressParam["state"] = bookingAddress?.state ?? ""
            bookingAddressParam["stateCode"] = bookingAddress?.stateCode ?? ""
        }
        params["booking_address_response"] = bookingAddressParam
       
//       do {
//           let jsonData = try JSONSerialization.data(withJSONObject: bookingAddressParam, options: .prettyPrinted)
//           if let jsonString = String(data: jsonData, encoding: .utf8) {
//               print(jsonString)
//               params["booking_address_response"] = jsonString
//           }
//       } catch {
//           print("Error serializing JSON: \(error)")
//       }
       
        return params
    }
    
}
