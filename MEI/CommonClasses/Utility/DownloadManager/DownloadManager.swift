//
//  DownloadManager.swift
//  MEI
//
//  Created by Visions  IOS on 19/11/24.
//
import Foundation
import SwiftUI

class DownloadManager: ObservableObject {
    @Published var progress: Double = 0.0
    @Published var isDownloading: Bool = false
    @Published var downloadComplete: Bool = false
    @Published var errorMessage: String? = nil
    
    var observations: [URLSessionTask: NSKeyValueObservation] = [:]

    func downloadFile(from url: URL, to destinationURL: URL) {
        let task = URLSession.shared.downloadTask(with: url) { [weak self] (location, response, error) in
            guard let self = self else { return }
            
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                    self.isDownloading = false
                }
                return
            }
            
            guard let location = location else {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to get file location."
                    self.isDownloading = false
                }
                return
            }
            
            do {
                // Move the downloaded file to the desired destination
                try FileManager.default.moveItem(at: location, to: destinationURL)
                DispatchQueue.main.async {
                    NotificationManager.shared.scheduleNotification(in: 0.5, title: LocalizedText.download_complete_.localized(), body: destinationURL.lastPathComponent, userInfo: ["url":destinationURL, "file": destinationURL.lastPathComponent, "status": true, "notification_type": "download_file"])
                    self.downloadComplete = true
                    self.isDownloading = false
                }
            } catch {
                DispatchQueue.main.async {
                    NotificationManager.shared.scheduleNotification(in: 0.5, title: LocalizedText.download_failed_.localized(), body: destinationURL.lastPathComponent, userInfo: ["url":destinationURL, "file": destinationURL.lastPathComponent, "status": false, "notification_type": "download_file"])
                    self.errorMessage = "Failed to save file: \(error.localizedDescription)"
                    self.isDownloading = false
                }
            }
        }
        
        // Observe progress if desired
//        task.observe(\.countOfBytesReceived) { task, _ in
//            DispatchQueue.main.async {
//                let progress = Double(task.countOfBytesReceived) / Double(task.countOfBytesExpectedToReceive)
//                self.progress = progress
//            }
//        }
        
        
        observations[task] = task.observe(\.countOfBytesReceived, options: [.new]) { [weak self] task, _ in
            guard let self = self else { return }
            DispatchQueue.main.async {
                let expected = Double(task.countOfBytesExpectedToReceive)
                let received = Double(task.countOfBytesReceived)
                self.progress = expected > 0 ? received / expected : 0
            }
        }
        
        self.isDownloading = true
        task.resume()
    }
    
    
    // some file check fuction
    
    // Helper function to get the URL for a specific file in the app's document directory
    func getFileURL(for fileName: String) -> URL? {
        let fileManager = FileManager.default
        // Get the URL for the document directory in the app's sandboxed environment
        guard let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return nil
        }
        // Append the file name to the documents directory URL
        return documentsDirectory.appendingPathComponent(fileName)
    }
    
    func fileExists(at path: URL) -> Bool {
        let fileManager = FileManager.default
        return fileManager.fileExists(atPath: path.path)
    }
    
//    func openDownloadedFile(at path: String) { //old
//           let fileURL = URL(fileURLWithPath: path)
//
//           // Open the file using UIDocumentInteractionController or any method based on file type
//           let documentController = UIDocumentInteractionController(url: fileURL)
//           documentController.presentOptionsMenu(from: CGRect.zero, in: UIApplication.shared.windows.first!, animated: true)
//       }
    
    func openDownloadedFile(at path: String) {
        let fileURL = URL(fileURLWithPath: path)
        let documentController = UIDocumentInteractionController(url: fileURL)

        // Find the top window's root view for presentation
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first,
           let rootView = window.rootViewController?.view {
            
            documentController.presentOptionsMenu(from: CGRect.zero, in: rootView, animated: true)
        } else {
            print("Unable to find a valid window or root view.")
        }
    }
}
