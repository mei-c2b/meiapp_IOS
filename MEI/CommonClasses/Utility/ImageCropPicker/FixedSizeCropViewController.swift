//
//  FixedSizeCropViewController.swift
//  MEI
//
//  Created by Visions  IOS on 01/10/24.
//
import UIKit
import TOCropViewController

class FixedSizeCropViewController: TOCropViewController {
    var cropSize: CGSize?

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        if let cropSize = cropSize {
            // Center the crop view
            let cropFrame = CGRect(x: (view.bounds.width - cropSize.width) / 2,
                                   y: (view.bounds.height - cropSize.height) / 2,
                                   width: cropSize.width,
                                   height: cropSize.height)
            cropView.frame = cropFrame
            
            // Lock aspect ratio to the fixed size
            cropView.aspectRatioLockEnabled = true
            
            // Set the aspect ratio
            cropView.setAspectRatio(cropSize, animated: false)
            cropView.gridOverlayView.layer.borderColor = UIColor.red.cgColor // Optional: Add a border for visibility
            cropView.gridOverlayView.layer.borderWidth = 2.0
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if let cropSize = cropSize {
            cropView.setAspectRatio(cropSize, animated: false)
        }
    }
    
    override func viewDidLoad() {
         super.viewDidLoad()
         // Disable resizing
         cropView.aspectRatioLockEnabled = true
     }
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("cropview viewDidDisappear")
    }
}

import SwiftUI
import Photos
import TOCropViewController

struct FixImageCropPicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    var cropSize: CGSize
    var onComplete: (UIImage?) -> Void // Correct type here

    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate, TOCropViewControllerDelegate {
        var parent: FixImageCropPicker
        
        init(parent: FixImageCropPicker) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let originalImage = info[.originalImage] as? UIImage {
                parent.onComplete(originalImage)
//                let cropViewController = FixedSizeCropViewController(image: originalImage)
//                cropViewController.cropSize = parent.cropSize
//                cropViewController.resetAspectRatioEnabled = false
//                cropViewController.delegate = self
//                picker.pushViewController(cropViewController, animated: true)
            }
            picker.dismiss(animated: true)
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true, completion: nil)
        }

        func cropViewController(_ cropViewController: TOCropViewController, didCropTo image: UIImage) {
            parent.onComplete(image) // Call onComplete with the cropped image
            cropViewController.dismiss(animated: true, completion: nil)
        }
        
        func cropViewController(_ cropViewController: TOCropViewController, didCropToCircularImage image: UIImage, with cropRect: CGRect, angle: Int) {
            parent.onComplete(image) // Call onComplete with the cropped image
            cropViewController.dismiss(animated: true, completion: nil)
        }

        func cropViewController(_ cropViewController: TOCropViewController, didFailToCropWithError error: Error) {
            print("Failed to crop image: \(error.localizedDescription)")
            cropViewController.dismiss(animated: true, completion: nil)
        }
        
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = context.coordinator
        imagePicker.sourceType = .photoLibrary
        return imagePicker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {
        // No updates needed
    }
    
}

import SwiftUI
import Photos
import UIKit

struct ExampleFixImageCropPicker: View {
    @State private var selectedImage: UIImage? = nil
    @State private var showImagePicker = false

    var body: some View {
        VStack {
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .clipped()
            } else {
                Text("No image selected")
                    .font(.headline)
            }

            Button("Pick Image") {
                showImagePicker.toggle()
            }
            .sheet(isPresented: $showImagePicker) {
                FixImageCropPicker(image: $selectedImage, cropSize: CGSize(width: 300, height: 300)) { croppedImage in
                    if let croppedImage = croppedImage {
                        self.selectedImage = croppedImage
                    }
                }
            }
        }
        .padding()
    }
}

#Preview {
    ExampleFixImageCropPicker()
}

