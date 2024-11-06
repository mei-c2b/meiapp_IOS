//
//  LocationInfo.swift
//  MEI
//
//  Created by Visions  IOS on 04/11/24.
//

import CoreLocation

struct LocationInformation {
    let name, locality, subLocality, administrativeArea, postalCode, country, formattedAddress: String
    let latitude, longitude: Double
}

class LocationInfo: ObservableObject {
    private var cityName = ""
    private var countryName = ""
    private var postalCode = ""
    private var name = ""
    private var subLocality = ""
    private var locality = ""
    private var administrativeArea = ""
    private var country = ""
    private var latitude = 0.0
    private var longitude = 0.0
    private var formattedAddress = ""
    
    func getCityAndCountryLocation(latitude: Double, longitude: Double, completion: @escaping (String?, String?) -> Void) {
        CLGeocoder().reverseGeocodeLocation(CLLocation(latitude: latitude, longitude: longitude)) { placemarks, _ in
            guard let placemark = placemarks?.first else { completion(nil, nil); return }
            self.cityName = placemark.locality ?? ""
            self.countryName = placemark.country ?? ""
            completion(self.cityName, self.countryName)
        }
    }
    
    func getAddressLocation(latitude: Double, longitude: Double, completion: @escaping (LocationInformation?) -> Void) {
        CLGeocoder().reverseGeocodeLocation(CLLocation(latitude: latitude, longitude: longitude)) { placemarks, _ in
            guard let placemark = placemarks?.first else { completion(nil); return }
            self.cityName = placemark.locality ?? ""
            self.countryName = placemark.country ?? ""
            self.postalCode = placemark.postalCode ?? ""
            self.name = placemark.name ?? ""
            self.subLocality = placemark.subLocality ?? ""
            self.locality = placemark.locality ?? ""
            self.administrativeArea = placemark.administrativeArea ?? ""
            self.country = placemark.country ?? ""
            
            var address: String = ""
            address = address.isEmpty ? self.name : "\(address), \(self.name)"
            address = address.isEmpty ? self.locality : "\(address), \(self.locality)"
            address = address.isEmpty ? self.subLocality : "\(address), \(self.subLocality)"
            address = address.isEmpty ? self.administrativeArea : "\(address), \(self.administrativeArea)"
            address = address.isEmpty ? self.postalCode : "\(address), \(self.postalCode)"
            address = address.isEmpty ? self.country : "\(address), \(self.country)"
            
            self.formattedAddress = address
            
            completion(LocationInformation.init(name: self.name, locality: self.locality, subLocality: self.subLocality, administrativeArea: self.administrativeArea, postalCode: self.postalCode, country: self.country, formattedAddress: self.formattedAddress, latitude: latitude, longitude:longitude))
        }
    }
    
    func getNameCity() -> String { cityName }
    
    func getNameCountry() -> String { countryName }
}
