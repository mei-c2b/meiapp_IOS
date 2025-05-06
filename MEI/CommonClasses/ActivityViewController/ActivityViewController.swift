//
//  ActivityViewController.swift
//  MEI
//
//  Created by Visions  IOS on 09/01/25.
//

import SwiftUI
import UIKit

struct ActivityViewController: UIViewControllerRepresentable {
    var items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        return UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {
        // No need to update the UIActivityViewController, it's shown when presented
    }
}

