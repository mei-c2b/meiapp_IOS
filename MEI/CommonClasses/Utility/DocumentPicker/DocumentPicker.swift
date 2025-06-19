//
//  DocumentPicker.swift
//  MEI
//
//  Created by Visions  IOS on 13/12/24.
//

//import SwiftUI
//import MobileCoreServices
//import UniformTypeIdentifiers
import SwiftUI
import UniformTypeIdentifiers
import UIKit

struct DocumentPicker: UIViewControllerRepresentable {
    class Coordinator: NSObject, UIDocumentPickerDelegate {
        var parent: DocumentPicker
        
        init(parent: DocumentPicker) {
            self.parent = parent
        }
        
//        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
//            if let url = urls.first {
//                // Handle the selected file URL
//                parent.onFilePicked(url)
//            }
//        }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
                    // Request access to the selected file URL
                    guard let fileURL = urls.first else { return }

                    // Try to start accessing the resource
                    if fileURL.startAccessingSecurityScopedResource() {
                        parent.onFilePicked(fileURL)
                    } else {
                        // Handle the error if access cannot be granted
                        print("Error: Cannot access the selected file.")
//                        parent.onFilePicked(nil)
                    }
                }
        
        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            // Handle cancellation
            parent.onCancel()
        }
    }
    
    var allowedTypes: [UTType]
    var onFilePicked: (URL) -> Void
    var onCancel: () -> Void
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(parent: self)
    }
    
    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: allowedTypes)
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
}

