//
//  CameraManager.swift
//  MEI
//
//  Created by Visions  IOS on 10/03/25.
//

import Foundation
import AVFoundation
import UIKit

class CameraManager: NSObject, ObservableObject {
  
    
    @Published var cameraPermissionGranted: Bool = false
    
    func checkCameraPermission(completion: @escaping (Bool, AVAuthorizationStatus) -> Void) {
        let checkPermission = AVCaptureDevice.authorizationStatus(for: .video)
        switch checkPermission {
        case .authorized:
            completion(true, checkPermission)
        case .denied, .restricted:
            completion(false, checkPermission)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { response in
                DispatchQueue.main.async {
                    completion(response, checkPermission)
                }
            }
        @unknown default:
            completion(false, checkPermission)
        }
    }
    
    // Check current camera permission status
    func checkCameraPermission() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            cameraPermissionGranted = true
        case .denied, .restricted:
            cameraPermissionGranted = false
        case .notDetermined:
            requestCameraPermission()
        @unknown default:
            cameraPermissionGranted = false
        }
    }
    
    // Request camera permission if not determined
    private func requestCameraPermission() {
        AVCaptureDevice.requestAccess(for: .video) { response in
            DispatchQueue.main.async {
                self.cameraPermissionGranted = response
            }
        }
    }
    
    // Open app settings to change permission
    func openAppSettings() {
        if let settingsUrl = URL(string: UIApplication.openSettingsURLString) {
            if UIApplication.shared.canOpenURL(settingsUrl) {
                UIApplication.shared.open(settingsUrl, options: [:], completionHandler: nil)
            }
        }
    }
    
}
