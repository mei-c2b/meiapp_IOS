//
//  paymentsheetPresenter.swift
//  MEI
//
//  Created by Visions  IOS on 03/03/25.
//

import UIKit
import SwiftUI
import StripePayments
import StripePaymentSheet

struct PaymentSheetPresenter: UIViewControllerRepresentable {
    @Binding var presented: Bool
    @State private var isAlreadyPresented = false
    weak var paymentSheet: PaymentSheet?
    let onCompletion: (PaymentSheetResult) -> Void

    func makeCoordinator() -> Coordinator {
        return Coordinator(parent: self)
    }

    func makeUIViewController(context: Context) -> UIViewController {
        return UIViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        if presented && !isAlreadyPresented {
            context.coordinator.presentPaymentSheet(on: uiViewController)
            DispatchQueue.main.async {
                isAlreadyPresented = true
            }
        } else if !presented && isAlreadyPresented {
            context.coordinator.forciblyDismissPaymentSheet(from: uiViewController)
            DispatchQueue.main.async {
                isAlreadyPresented = false
            }
        }
    }

    class Coordinator {

        let parent: PaymentSheetPresenter

        init(parent: PaymentSheetPresenter) {
            self.parent = parent
        }

        // Present the PaymentSheet
        func presentPaymentSheet(on controller: UIViewController) {
            if let presenter = findViewControllerPresenter(from: controller) {
                parent.paymentSheet?.present(from: presenter) { result in
                    self.parent.presented = false
                    self.parent.isAlreadyPresented = false
                    self.parent.onCompletion(result)
                }
            }
        }

        // Dismiss the PaymentSheet
        func forciblyDismissPaymentSheet(from controller: UIViewController) {
            controller.dismiss(animated: true, completion: nil)
        }

        // Find a UIViewController in the responder chain to act as a presenter
        func findViewControllerPresenter(from responder: UIResponder) -> UIViewController? {
            var currentResponder: UIResponder? = responder
            while let nextResponder = currentResponder?.next {
                if let viewController = nextResponder as? UIViewController {
                    return viewController
                }
                currentResponder = nextResponder
            }
            return nil
        }
    }
}
