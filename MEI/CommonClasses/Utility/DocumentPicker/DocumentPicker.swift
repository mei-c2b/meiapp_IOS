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

import SwiftUI
import UIKit

struct TomImagePicker: UIViewControllerRepresentable {
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        var parent: TomImagePicker
        
        init(parent: TomImagePicker) {
            self.parent = parent
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.onCancel()
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            // Check if the selected image exists
            if let image = info[.editedImage] as? UIImage {
                // If editing was done, use the edited image
                parent.onImagePicked(image)
            } else if let image = info[.originalImage] as? UIImage {
                // If no editing was done, use the original image
                parent.onImagePicked(image)
            }
        }
    }
    
    var sourceType: UIImagePickerController.SourceType
    var onImagePicked: (UIImage) -> Void
    var onCancel: () -> Void
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(parent: self)
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = sourceType
        picker.allowsEditing = false  // Allow image editing (cropping, rotating, etc.)
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
}

import SwiftUI

struct ContentViewwe: View {
    @State private var selectedFileURL: URL?
    @State private var showDocumentPicker = false
    
    @State private var selectedImage: UIImage?
    @State private var showImagePicker = false
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
    
    var body: some View {
        VStack{
            documentPickerView
            imagePickerView
        }
        .padding()
    }
    
    var documentPickerView: some View {
        VStack {
            if let fileURL = selectedFileURL {
                Text("Selected File: \(fileURL.lastPathComponent)")
                    .padding()
            } else {
                Text("No file selected")
                    .padding()
            }
            
            Button(action: {
                showDocumentPicker.toggle()
            }) {
                Text("Pick a File")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .sheet(isPresented: $showDocumentPicker) {
                DocumentPicker(
                    allowedTypes: [UTType.pdf, UTType.text, UTType.rawImage], // Allow PDFs and Text files
                    onFilePicked: { url in
                        self.selectedFileURL = url
                        showDocumentPicker = false
                    },
                    onCancel: {
                        showDocumentPicker = false
                    }
                )
            }
        }
    }
    
    var imagePickerView: some View {
        VStack {
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
            } else {
                Text("No image selected")
                    .padding()
            }
            HStack {
                Button(action: {
                    sourceType = .photoLibrary
                    showImagePicker.toggle()
                }) {
                    Text("Pick Image from Library")
                }
                .padding()
                
                Button(action: {
                    sourceType = .camera
                    showImagePicker.toggle()
                }) {
                    Text("Take Photo")
                }
                .padding()
            }
            
            
        }
        .sheet(isPresented: $showImagePicker) {
            TomImagePicker(
                sourceType: sourceType,
                onImagePicked: { image in
                    self.selectedImage = image
                    showImagePicker = false
                },
                onCancel: {
                    showImagePicker = false
                }
            )
        }
    }
    
    
    
}

