//
//  ImagePicker.swift
//  MEI
//
//  Created by Visions  IOS on 25/07/24.
//

import Foundation
import SwiftUI


struct ImagePicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @Binding var selectedImage: UIImage

    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePicker>) -> UIImagePickerController {

        let imagePicker = UIImagePickerController()
        imagePicker.allowsEditing = false
        imagePicker.sourceType = sourceType
        imagePicker.delegate = context.coordinator
        imagePicker.allowsEditing = true

        return imagePicker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<ImagePicker>) {

    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

        var parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

            if let image = info[UIImagePickerController.InfoKey.editedImage] as? UIImage {
                parent.selectedImage = image
            } else if let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
                parent.selectedImage = image
            }

            parent.presentationMode.wrappedValue.dismiss()
        }

    }
    
    
}

struct FrontCameraPicker: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    @Binding var selectedImage: UIImage

//    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePicker>) -> UIImagePickerController {
//
//        let imagePicker = UIImagePickerController()
//        imagePicker.allowsEditing = false
//        imagePicker.sourceType = .camera
//        imagePicker.delegate = context.coordinator
//        imagePicker.allowsEditing = true
//        imagePicker.showsCameraControls = false
//
//        if UIImagePickerController.isCameraDeviceAvailable(.front){
//            imagePicker.cameraDevice = .front
//        }
//        return imagePicker
//    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        picker.allowsEditing = true

        // Force front camera
        if UIImagePickerController.isCameraDeviceAvailable(.front) {
            picker.cameraDevice = .front
        }

        // Hide default controls & add overlay
        picker.showsCameraControls = true

        // Custom capture button overlay
//        let overlay = UIButton(type: .custom)
//        overlay.frame = CGRect(x: UIScreen.main.bounds.midX - 35,
//                               y: UIScreen.main.bounds.height - 100,
//                               width: 70,
//                               height: 70)
//        overlay.layer.cornerRadius = 35
//        overlay.backgroundColor = UIColor.white.withAlphaComponent(0.8)
//        overlay.layer.borderWidth = 3
//        overlay.layer.borderColor = UIColor.gray.cgColor
//
//        overlay.addTarget(context.coordinator,
//                          action: #selector(Coordinator.takePicture),
//                          for: .touchUpInside)
//
//        picker.cameraOverlayView = overlay

        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        var parent: FrontCameraPicker
        weak var picker: UIImagePickerController?

        init(_ parent: FrontCameraPicker) {
            self.parent = parent
        }

        @objc func takePicture() {
            picker?.takePicture()
        }

        func imagePickerControllerDidFinish(_ picker: UIImagePickerController) {
            self.picker = picker
        }

        func imagePickerController(_ picker: UIImagePickerController,
                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.editedImage] as? UIImage {
                parent.selectedImage = image
            } else if let image = info[.originalImage] as? UIImage {
                parent.selectedImage = image
            }
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

