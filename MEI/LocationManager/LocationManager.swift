//
//  LocationManager.swift
//  MEI
//
//  Created by Visions  IOS on 04/11/24.
//

import SwiftUI
import CoreLocation

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private var locationManager = CLLocationManager()
    private var geocoder = CLGeocoder()
    
    @Published var authorizationStatus: CLAuthorizationStatus?
    @Published var location: CLLocationCoordinate2D?
    @Published var countryName: String?
    @Published var errorMessage: String?
    
    override init() {
        super.init()
        self.locationManager.delegate = self
        self.locationManager.requestWhenInUseAuthorization()
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            authorizationStatus = manager.authorizationStatus
            locationManager.startUpdatingLocation()
            
        case .restricted, .denied:
            authorizationStatus = manager.authorizationStatus
            
        case .notDetermined:
            authorizationStatus = .notDetermined
            manager.requestWhenInUseAuthorization()
            
        @unknown default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        self.location = location.coordinate
        reverseGeocode(location: location)
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to find user's location: \(error.localizedDescription)")
        self.errorMessage = "Failed to find user's location: \(error.localizedDescription)"
    }
    
    func startLocation() {
        if authorizationStatus == .authorizedWhenInUse || authorizationStatus == .authorizedAlways {
            locationManager.startUpdatingLocation()
        }
    }
    
    func stopLocation() {
        locationManager.stopUpdatingLocation()
    }
    
    private func reverseGeocode(location: CLLocation) {
        geocoder.reverseGeocodeLocation(location) { [weak self] placemarks, error in
            if let error = error {
                self?.errorMessage = "Geocoding error: \(error.localizedDescription)"
                print("Geocoding error: \(error.localizedDescription)")
                return
            }
            
            guard let placemark = placemarks?.first, let country = placemark.country else {
                self?.errorMessage = "No country found"
                print("No country found")
                return
            }
            
            self?.countryName = country
        }
    }
}


class LocationPermissionManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private var locationManager = CLLocationManager()
    
    @Published var authorizationStatus: CLAuthorizationStatus?
    
    override init() {
        super.init()
        self.locationManager.delegate = self
        self.locationManager.requestWhenInUseAuthorization()
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            authorizationStatus = manager.authorizationStatus
        case .restricted, .denied:
            authorizationStatus = manager.authorizationStatus
        case .notDetermined:
            authorizationStatus = .notDetermined
        @unknown default:
            break
        }
    }
}

//
//class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
//    private var locationManager = CLLocationManager()
//    private var geocoder = CLGeocoder()
//    
//    @Published var authorizationStatus: CLAuthorizationStatus?
//    @Published var location: CLLocationCoordinate2D?
//    @Published var countryName: String?
//    
//    override init() {
//        super.init()
//        self.locationManager.delegate = self
//        self.locationManager.requestWhenInUseAuthorization()
//        self.locationManager.startUpdatingLocation()
//    }
//    
//    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
//           switch manager.authorizationStatus {
//           case .authorizedWhenInUse:  // Location services are available.
//               // Insert code here of what should happen when Location services are authorized
//               authorizationStatus = .authorizedWhenInUse
//               locationManager.requestLocation()
//               break
//               
//           case .restricted:  // Location services currently unavailable.
//               // Insert code here of what should happen when Location services are NOT authorized
//               authorizationStatus = .restricted
//               break
//               
//           case .denied:  // Location services currently unavailable.
//               // Insert code here of what should happen when Location services are NOT authorized
//               authorizationStatus = .denied
//               break
//               
//           case .notDetermined:        // Authorization not determined yet.
//               authorizationStatus = .notDetermined
//               manager.requestWhenInUseAuthorization()
//               break
//               
//           default:
//               break
//           }
//       }
//    
//    
//    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
//        guard let location = locations.last else { return }
//        self.location = location.coordinate
//        reverseGeocode(location: location)
//    }
//    
//    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
//        print("Failed to find user's location: \(error.localizedDescription)")
//    }
//    
//    func stopLocation() {
//        locationManager.stopUpdatingLocation()
//    }
//    
//    private func reverseGeocode(location: CLLocation) {
//        geocoder.reverseGeocodeLocation(location) { [weak self] placemarks, error in
//            if let error = error {
//                print("Geocoding error: \(error.localizedDescription)")
//                return
//            }
//            
//            guard let placemark = placemarks?.first, let country = placemark.country else {
//                print("No country found")
//                return
//            }
//            
//            self?.countryName = country
//        }
//    }
//}
