//
//  MapView.swift
//  MEI
//
//  Created by Visions  IOS on 01/10/24.
//

import SwiftUI
import GooglePlaces

struct PlacePickerView: UIViewControllerRepresentable {
    class Coordinator: NSObject, GMSAutocompleteViewControllerDelegate {
       
        var parent: PlacePickerView
        
        init(parent: PlacePickerView) {
            self.parent = parent
        }
        func wasCancelled(_ viewController: GMSAutocompleteViewController) {
            print("GMSAutocompleteViewController wasCancelled")
            parent.dismiss()
        }
        
        func viewController(_ viewController: GMSAutocompleteViewController, didAutocompleteWith place: GMSPlace) {
            parent.selectedPlace = place
            parent.dismiss()
        }
        
        func viewController(_ viewController: GMSAutocompleteViewController, didFailAutocompleteWithError error: Error) {
            print("Error: \(error.localizedDescription)")
        }
        
        func viewControllerDidCancel(_ viewController: GMSAutocompleteViewController) {
            parent.dismiss()
        }
    }

    @Binding var selectedPlace: GMSPlace?
    
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }
    
    func makeUIViewController(context: Context) -> GMSAutocompleteViewController {
        let autocompleteController = GMSAutocompleteViewController()
        autocompleteController.delegate = context.coordinator
        return autocompleteController
    }
    
    func updateUIViewController(_ uiViewController: GMSAutocompleteViewController, context: Context) {
        // No need to update the controller
    }

//    func dismissold() {
//        if let rootViewController = UIApplication.shared.windows.first?.rootViewController {
//            rootViewController.dismiss(animated: true, completion: nil)
//        }
//    }
    
    func dismiss() {
        guard let windowScene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive }),
              let rootViewController = windowScene.windows
            .first(where: { $0.isKeyWindow })?.rootViewController else {
            return
        }

        rootViewController.dismiss(animated: true, completion: nil)
    }
}

/*
// Use of PlacePickerView
struct TestMapView: View {
    @State private var selectedPlace: GMSPlace? = nil
    @State private var showingPlacePicker = false

    var body: some View {
        VStack {
            if let place = selectedPlace {
                Text("Selected Place: \(place.name ?? "Unknown")")
            } else {
                Text("No Place Selected")
            }
            Button("Pick a Place") {
                showingPlacePicker.toggle()
            }
            .sheet(isPresented: $showingPlacePicker) {
                PlacePickerView(selectedPlace: $selectedPlace)
            }
        }
        .padding()
    }
}
*/
