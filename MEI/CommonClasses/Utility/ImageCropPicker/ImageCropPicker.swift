//
//  ImageCropPicker.swift
//  MEI
//
//  Created by Visions  IOS on 01/10/24.
//

import SwiftUI
import Photos
import SwiftyCrop

struct ImageCropPicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    var onComplete: (UIImage?) -> Void

    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        var parent: ImageCropPicker
        
        init(parent: ImageCropPicker) {
            self.parent = parent
        }
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let originalImage = info[.originalImage] as? UIImage {
                parent.onComplete(originalImage)
            }
//            picker.dismiss(animated: true, completion: nil) // Dismiss after pushing
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    func makeUIViewController(context: Context) -> UINavigationController {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = context.coordinator
        imagePicker.sourceType = .photoLibrary

        return UINavigationController(rootViewController: imagePicker)
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {
        // No updates needed
    }
}


struct CustomCropPickerView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedImage: UIImage?
    @State private var tempSelectedImage: UIImage?
    @State private var showImagePicker = false
    
    private let configuration = SwiftyCropConfiguration(
        maxMagnificationScale:4.0,
        maskRadius: 130,
        cropImageCircular: false,
        rotateImage: true,
        zoomSensitivity: 5.0,
        rectAspectRatio: 1/2
    )
    
    var body: some View {
        if showImagePicker {
            if let tempSelectedImage = tempSelectedImage {
                SwiftyCropView(
                    imageToCrop: tempSelectedImage,
                    maskShape: .rectangle,
                    configuration: configuration
                ) { croppedImage in
                    // cropped image
                    self.selectedImage = croppedImage
                    dismiss()
                }
            } else {
                HStack{}.onAppear {
                    dismiss()
                }
            }
        } else {
            ImageCropPicker(image: $selectedImage) { croppedImage in
                self.tempSelectedImage = croppedImage
                self.showImagePicker = true
            }
        }
    }
}


struct ExampleImageCropPicker: View {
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
                ImageCropPicker(image: $selectedImage) { croppedImage in
                    self.selectedImage = croppedImage
                }
            }
        }
        .padding()
    }
}

#Preview {
    ExampleImageCropPicker()
}




