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


import SwiftUI
import UIKit
import TOCropViewController

struct ImagePickerForAspectRatio: UIViewControllerRepresentable {
    @Environment(\.presentationMode) private var presentationMode
    var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @Binding var selectedImage: UIImage

    func makeUIViewController(context: UIViewControllerRepresentableContext<ImagePickerForAspectRatio>) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.allowsEditing = false
        imagePicker.sourceType = sourceType
        imagePicker.delegate = context.coordinator
        return imagePicker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: UIViewControllerRepresentableContext<ImagePickerForAspectRatio>) {
        // No updates needed
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate, TOCropViewControllerDelegate {
        var parent: ImagePickerForAspectRatio

        init(_ parent: ImagePickerForAspectRatio) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            
            guard let image = info[.originalImage] as? UIImage else {
                print("Error: No valid image found in info[.originalImage]")
                DispatchQueue.main.async {
                    self.parent.presentationMode.wrappedValue.dismiss()
                }
                return
            }

            // Log image details
            print("Debug: Selected image size: \(image.size), scale: \(image.scale)")
    //        let targetSize = CGSize(width: 3024.0, height: 4032.0) // 3:2 for ID card
            let targetSize = CGSize(width: 1400, height: 1000) // 3:2 for ID card
            guard let resizedImage = resizeImage(image: image, targetSize: targetSize) else {
                print("Error: Failed to resize image")
                DispatchQueue.main.async {
                    self.parent.selectedImage = image // Fallback to original image
                    self.parent.presentationMode.wrappedValue.dismiss()
                }
                return
            }
            
       
             func resizeImage(image: UIImage, targetSize: CGSize) -> UIImage? {
                print("Debug: Resizing image from \(image.size) to \(targetSize)")
                let size = image.size
                let widthRatio = targetSize.width / size.width
                let heightRatio = targetSize.height / size.height
                let newSize = widthRatio > heightRatio ?
                    CGSize(width: size.width * heightRatio, height: size.height * heightRatio) :
                    CGSize(width: size.width * widthRatio, height: size.height * widthRatio)

                let rect = CGRect(x: 0, y: 0, width: newSize.width, height: newSize.height)

                UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
                defer { UIGraphicsEndImageContext() }
                image.draw(in: rect)
                guard let resizedImage = UIGraphicsGetImageFromCurrentImageContext() else {
                    print("Error: Failed to create resized image")
                    return nil
                }
                return resizedImage
            }

            
            if let image = info[.originalImage] as? UIImage {
                // Present TOCropViewController with 3:2 aspect ratio for ID card
                let cropViewController = TOCropViewController(image: resizedImage)
                cropViewController.delegate = self
                cropViewController.aspectRatioPreset = .presetCustom
                cropViewController.aspectRatioLockEnabled = true
                cropViewController.customAspectRatio = CGSize(width: 3, height: 2) // ID card aspect ratio
                cropViewController.resetAspectRatioEnabled = false // Prevent changing aspect ratio
                cropViewController.showOnlyIcons = true // Optional: cleaner UI
                picker.present(cropViewController, animated: true, completion: nil)
                
            }
        }

        // TOCropViewControllerDelegate method
        func cropViewController(_ cropViewController: TOCropViewController, didCropTo image: UIImage, with rect: CGRect, angle: Int) {
            parent.selectedImage = image
            cropViewController.dismiss(animated: true) {
                    // Then dismiss SwiftUI sheet (after UIKit finishes)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        self.parent.presentationMode.wrappedValue.dismiss()
                    }
                }
            //parent.presentationMode.wrappedValue.dismiss()
        }

        // Handle cancel in TOCropViewController
        func cropViewControllerDidCancel(_ cropViewController: TOCropViewController) {
            cropViewController.dismiss(animated: true) {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        self.parent.presentationMode.wrappedValue.dismiss()
                    }
                }
           // parent.presentationMode.wrappedValue.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            print("Debug: User canceled image picker")
//            DispatchQueue.main.async {
//                self.parent.presentationMode.wrappedValue.dismiss()
//            }
            picker.dismiss(animated: true) {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        self.parent.presentationMode.wrappedValue.dismiss()
                    }
                }
        }
        
        
    }
}

