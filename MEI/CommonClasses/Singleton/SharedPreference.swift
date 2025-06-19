//
//  SharedPreference.swift
//  MEI
//
//  Created by Visions  IOS on 05/07/24.
//

import Foundation
import SwiftUI
import UIKit
import GooglePlaces
import StoreKit

class Prefs
{
    private let defaults = UserDefaults.standard
    //UserDefaults keys
    private let openFirstTime = "openFirstTime"
    private let selectedAppLanguage = "selectedAppLanguage"
    private let deviceToken = "deviceToken"
    private let accessTokenType = "accessTokenType"
    private let accessToken = "access_token"
    private let languageScreen = "languageScreen"
    private let onboardingScreen = "onboardingScreen"
    private let email = "email"
    private let firstName = "first_name"
    private let lastName = "last_name"
    private let profileImage = "profile_img"
    private let sendPushNotification = "send_push_notification"
    private let supplierAccount = "is_supplier"
    private let receivedOrdersFilter = "received_orders_filter"
    private let placedOrdersFilter = "placed_orders_filter"
    private let receivedOrdersSortBy = "received_orders_sortby"
    private let placedOrdersSortBy = "placed_orders_sortby"
    private let supplierFilter = "supplier_filter"
    private let supplierSortby = "supplier_sortby"
    private let userID = "user_id"
    private let currencySymbol = "currency_symbol"
    private let purchaseSubcriptionPaymentDetail = "purchaseSubcriptionPaymentDetail"
    private let termsCondition = "terms_condition"
    private let privacyPolicy = "privacy_policy"
    private let shareLink = "share_link"
    private let faqs = "faqs"
    private let fcmToken = "fcmToken"
    private let veriffSessionID = "veriffSessionID"
    private let addressCountry = "address_country"
//    private let isfromTerminatedState = "isfromTerminatedState"
//    private let shareProfileSupplierID = "shareProfileSupplierID"
//    private let openByURL = "openByURL"
    private let sendEmailNotification = "send_email_notification"
    private let referralCode = "referral_code"
        
    var isUserID: Int {
        set {
            defaults.setValue(newValue, forKey: userID)
        }
        get {
            return defaults.integer(forKey: userID)
        }
    }
    
    var isOpenFirstTime: Bool {
        set {
            defaults.setValue(newValue, forKey: openFirstTime)
        }
        get {
            return defaults.bool(forKey: openFirstTime)
        }
    }
    
    var isSelectedAppLanguage: LanguageModel {
        set {
            
            let encoder = JSONEncoder()
            if let encoded = try? encoder.encode(newValue) {
                let defaults = UserDefaults.standard
                defaults.set(encoded, forKey: selectedAppLanguage)
            }
            
//            defaults.setValue(newValue, forKey: selectedAppLanguage)
            defaults.synchronize()
        }
        get {
            
            if let savedLanguage = defaults.object(forKey: selectedAppLanguage) as? Data {
                let decoder = JSONDecoder()
                if let loadedLanguage = try? decoder.decode(LanguageModel.self, from: savedLanguage) {
//                    print(loadedLanguage.name)
                    return loadedLanguage
                } else {
                    return LanguageModel(id: 1, name: "English", code: "en", icon: "static/icons/languages/en.svg", default_language: true)
                }
            } else {
                return LanguageModel(id: 1, name: "English", code: "en", icon: "static/icons/languages/en.svg", default_language: true)
            }
            
//            return defaults.string(forKey: selectedAppLanguage) ?? "en"
        }
    }
    
    var isLanguageScreen: Bool {
        set {
            defaults.setValue(newValue, forKey: languageScreen)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: languageScreen)
        }
    }
    
    var isOnboardingScreen: Bool {
        set {
            defaults.setValue(newValue, forKey: onboardingScreen)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: onboardingScreen)
        }
    }
    
    var isDeviceToken: String {
        set {
            defaults.setValue(newValue, forKey: deviceToken)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: deviceToken) ?? ""
        }
    }  
    
    var isFCMToken: String {
        set {
            defaults.setValue(newValue, forKey: fcmToken)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: fcmToken) ?? ""
        }
    }
    
    var isAccessTokenType: String {
        set {
            if newValue.lowercased() == AccessTokenType.bearer.rawValue.lowercased() {
                defaults.setValue(AccessTokenType.bearer.rawValue, forKey: accessTokenType)
            } else {
                defaults.setValue(newValue, forKey: accessTokenType)
            }
            defaults.synchronize()
                
        }
        get {
            return defaults.string(forKey: accessTokenType) ?? ""
        }
    }
    
    var isAccessToken: String {
        set {
            defaults.setValue(newValue, forKey: accessToken)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: accessToken) ?? ""
        }
    }
    
    var isEmail: String {
        set {
            defaults.setValue(newValue, forKey: email)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: email) ?? ""
        }
    }
    
    var isFirstName: String {
        set {
            defaults.setValue(newValue, forKey: firstName)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: firstName) ?? ""
        }
    }
    
    var isLastName: String {
        set {
            defaults.setValue(newValue, forKey: lastName)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: lastName) ?? ""
        }
    }
    
    var isProfileImage: String {
        set {
            defaults.setValue(newValue, forKey: profileImage)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: profileImage) ?? ""
        }
    }
    
    var isSendPushNotification: Bool {
        set {
            defaults.setValue(newValue, forKey: sendPushNotification)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: sendPushNotification)
        }
    }
    
    var isSupplierAccount: Bool {
        set {
            defaults.setValue(newValue, forKey: supplierAccount)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: supplierAccount)
        }
    }
    
    var filterReceivedOrders: FilterOrders {
        set {
            if let data = encodeToJSON(newValue) {
                defaults.setValue(data, forKey: receivedOrdersFilter)
                defaults.synchronize()
            }
        }
        get {
            if let data = defaults.data(forKey: receivedOrdersFilter), let filter: FilterOrders = decodeFromJSON(data) {
                return filter
            } else {
                return FilterOrders(orderStatus: nil, orderNumber: nil, orderDate: nil, bookingDate: nil)
            }
        }
    }
    
    var filterPlacedOrders: FilterOrders {
        set {
            if let data = encodeToJSON(newValue) {
                defaults.setValue(data, forKey: placedOrdersFilter)
                defaults.synchronize()
            }
        }
        get {
            if let data = defaults.data(forKey: placedOrdersFilter), let filter: FilterOrders = decodeFromJSON(data) {
                return filter
            } else {
                return FilterOrders(orderStatus: nil, orderNumber: nil, orderDate: nil, bookingDate: nil)
            }
        }
    }
    
    var sortbyReceivedOrders: SortByOrders {
        set {
            if let data = encodeToJSON(newValue) {
                defaults.setValue(data, forKey: receivedOrdersSortBy)
                defaults.synchronize()
            }
        }
        get {
            if let data = defaults.data(forKey: receivedOrdersSortBy), let sortby: SortByOrders = decodeFromJSON(data) {
                return sortby
            } else {
                return SortByOrders(sortBy: SortBy.orderDate.rawValue, sortOrder: SortOrder.newestToOldest.rawValue)
            }
        }
    }
    
    var sortbyPlacedOrders: SortByOrders {
        set {
            if let data = encodeToJSON(newValue) {
                defaults.setValue(data, forKey: placedOrdersSortBy)
                defaults.synchronize()
            }
        }
        get {
            if let data = defaults.data(forKey: placedOrdersSortBy), let sortby: SortByOrders = decodeFromJSON(data) {
                return sortby
            } else {
                return SortByOrders(sortBy: SortBy.orderDate.rawValue, sortOrder: SortOrder.newestToOldest.rawValue)
            }
        }
    }
    
    var filterSuppliers: FilterSuppliers {
        set {
            if let data = encodeToJSON(newValue) {
                UserDefaults.standard.setValue(data, forKey: supplierFilter)
                UserDefaults.standard.synchronize()
            }
        }
        get {
            if let data = UserDefaults.standard.data(forKey: supplierFilter), let filter: FilterSuppliers = decodeFromJSON(data) {
                return filter
            } else {
                return FilterSuppliers(rating: nil, minPrice: nil, maxPrice: nil, organization: nil, region: [], genderTag: nil)
            }
        }
    }
    
    var sortbySuppliers: SortBySuppliers {
        set {
            if let data = encodeToJSON(newValue) {
                defaults.setValue(data, forKey: supplierSortby)
                defaults.synchronize()
            }
        }
        get {
            if let data = defaults.data(forKey: supplierSortby), let sortby: SortBySuppliers = decodeFromJSON(data) {
                return sortby
            } else {
                return SortBySuppliers(sortBy: nil, sortOrder: nil)
            }
        }
    }
    
//    var sortbySupplierse: GMSPlace {
//        set {
//            if let data = encodeToJSON(newValue) {
//                defaults.setValue(data, forKey: supplierSortby)
//                defaults.synchronize()
//            }
//        }
//        get {
//            if let data = defaults.data(forKey: supplierSortby), let place: GMSPlace = decodeFromJSON(data) {
//                return place
//            } else {
//                return SortBySuppliers(sortBy: nil, sortOrder: nil)
//            }
//        }
//    }
    
    var isCurrencySymbol: String {
        set {
            defaults.setValue(newValue, forKey: currencySymbol)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: currencySymbol) ?? ""
        }
    }
    
    var purchaseSubcriptionPayment: MeiPurchaseSubcriptionPayment {
        set {
            if let data = encodeToJSON(newValue) {
                defaults.setValue(data, forKey: purchaseSubcriptionPaymentDetail)
                defaults.synchronize()
            }
        }
        get {
            if let data = defaults.data(forKey: purchaseSubcriptionPaymentDetail), let meiPurchaseSubcriptionPayment: MeiPurchaseSubcriptionPayment = decodeFromJSON(data) {
                return meiPurchaseSubcriptionPayment
            } else {
                return MeiPurchaseSubcriptionPayment(orderId: nil, productId: nil, purchaseTime: nil, purchaseState: nil, purchaseToken: nil, quantity: nil, autoRenewing: nil, acknowledged: nil, userID: nil, userEmail: nil, userDeviceRegion: nil, meiServerStatus: nil, sktransactionDate: nil, sktransactionIdentifier: nil, sktransactionStateRawValue: nil, sktransactionPaymentQuantity: nil, sktransactionPaymentProductIdentifier: nil)
            }
        }
    }
    
    var isTermsCondition: String {
        set {
            defaults.setValue(newValue, forKey: termsCondition)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: termsCondition) ?? ""
        }
    }
    
    var isFAQ: String {
        set {
            defaults.setValue(newValue, forKey: faqs)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: faqs) ?? ""
        }
    }
    
    var isPrivacyPolicy: String {
        set {
            defaults.setValue(newValue, forKey: privacyPolicy)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: privacyPolicy) ?? ""
        }
    }
    
    var isShareLink: String {
        set {
            defaults.setValue(newValue, forKey: shareLink)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: shareLink) ?? ""
        }
    }
    
    var isVeriffSessionID: String {
        set {
            defaults.setValue(newValue, forKey: veriffSessionID)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: veriffSessionID) ?? ""
        }
    }
    
    var isAddressCountry: String {
        set {
            defaults.setValue(newValue, forKey: addressCountry)
            defaults.synchronize()
        }
        get {
            return defaults.string(forKey: addressCountry) ?? ""
        }
    }
    
//    var isTerminatedState: Bool {
//       set {
//           defaults.setValue(newValue, forKey: isfromTerminatedState)
//           defaults.synchronize()
//       }
//       get {
//           return defaults.bool(forKey: isfromTerminatedState)
//       }
//   }
//    var isShareProfileSupplierID: Int? {
//        set {
//            if let supplierID = newValue {
//                defaults.setValue(String(supplierID), forKey: shareProfileSupplierID)
//            } else {
//                defaults.setValue(nil, forKey: shareProfileSupplierID)
//            }
//            defaults.synchronize()
//        }
//        get {
//            return Int(defaults.string(forKey: shareProfileSupplierID) ?? "")
//        }
//    }
//    
//    var isOpenByURL: String {
//        set {
//            defaults.setValue(newValue, forKey: openByURL)
//            defaults.synchronize()
//        }
//        get {
//            return defaults.string(forKey: openByURL) ?? ""
//        }
//    }
    
    var isSendEmailNotification: Bool {
        set {
            defaults.setValue(newValue, forKey: sendEmailNotification)
            defaults.synchronize()
        }
        get {
            return defaults.bool(forKey: sendEmailNotification)
        }
    }
    
    var isReferralCode: String {
        set {
            defaults.setValue(newValue, forKey: referralCode)
            defaults.synchronize()
        }
        
        get {
            return defaults.string(forKey: referralCode) ?? ""
        }
    }
    
    static func resetDefaults() {
        let lang = Prefs.shared.isSelectedAppLanguage
        if let bundleID = Bundle.main.bundleIdentifier {
            UserDefaults.standard.removePersistentDomain(forName: bundleID)
        }
        Prefs.shared.isSelectedAppLanguage = lang
        Prefs.shared.isLanguageScreen = true
        Prefs.shared.isOnboardingScreen = true
    }
  
    class var shared: Prefs {
        struct Static {
            static let instance = Prefs()
        }
      
        return Static.instance
    }
}

struct MeiPurchaseSubcriptionPayment: Codable {
    let orderId : String?
    let productId : String?
    let purchaseTime : Int?
    let purchaseState : Int?
    let purchaseToken : String?
    let quantity : Int?
    let autoRenewing : Bool?
    let acknowledged : Bool?
    let userID : Int?
    let userEmail : String?
    let userDeviceRegion: String?
    
    let meiServerStatus: Bool?
    
    let sktransactionDate: Date?
    let sktransactionIdentifier: String?
    let sktransactionStateRawValue: Int?
    let sktransactionPaymentQuantity: Int?
    let sktransactionPaymentProductIdentifier: String?
}

struct FilterOrders: Codable {
    let orderStatus: OrderStatus.RawValue?
    let orderNumber: String?
    let orderDate: Date?
    let bookingDate: Date?
}

struct SortByOrders: Codable {
    let sortBy: SortBy.RawValue?
    let sortOrder: SortOrder.RawValue?
}

struct FilterSuppliers: Codable {
    let rating: Double?
    let minPrice: Double?
    let maxPrice: Double?
    let organization: Organization?
    let region: [Region]
    let genderTag: Int?
}

struct SortBySuppliers: Codable {
    let sortBy: SortBy.RawValue?
    let sortOrder: SortOrder.RawValue?
}

func encodeToJSON<T: Codable>(_ value: T) -> Data? {
    let encoder = JSONEncoder()
    do {
        let jsonData = try encoder.encode(value)
        return jsonData
    } catch {
        print("Error encoding \(T.self): \(error)")
        return nil
    }
}

func decodeFromJSON<T: Codable>(_ data: Data) -> T? {
    let decoder = JSONDecoder()
    do {
        let value = try decoder.decode(T.self, from: data)
        return value
    } catch {
        print("Error decoding \(T.self): \(error)")
        return nil
    }
}

