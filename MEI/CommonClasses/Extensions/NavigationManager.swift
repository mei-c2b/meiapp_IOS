//
//  NavigationManager.swift
//  MEI
//
//  Created by Visions  IOS on 08/01/25.
//

import Foundation
import UIKit

extension UIApplication {
    
    var keyWindow: UIWindow? {
        UIApplication.shared.connectedScenes
            .filter { $0.activationState == .foregroundActive }
            .first(where: { $0 is UIWindowScene })
            .flatMap({ $0 as? UIWindowScene })?.windows
            .first(where: \.isKeyWindow)
    }
    
//   func topViewController() -> UIViewController? {
//        let controller = keyWindow?.rootViewController
//        if let tabController = controller as? UITabBarController {
//            return tabController.selectedViewController
//        }
//
//        if let navController = controller as? UINavigationController {
//            return navController.visibleViewController
//        }
//
//        if let presented = controller?.presentedViewController {
//            return presented
//        }
//
//        return controller
//    }
    
//    func windowsTopViewControllerold() -> UIViewController? {
//        guard var topVC = UIApplication.shared.windows.first?.rootViewController else {
//            return nil
//        }
//        // iterate til we find the topmost presented view controller
//        // if you don't you'll get an error since you can't present 2 vcs from the same level
//        while let presentedVC = topVC.presentedViewController {
//            topVC = presentedVC
//        }
//        return topVC
//    }
    func windowsTopViewController() -> UIViewController? {
        guard let windowScene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive }),
              let rootVC = windowScene.windows.first(where: { $0.isKeyWindow })?.rootViewController else {
            return nil
        }

        var topVC = rootVC
        while let presentedVC = topVC.presentedViewController {
            topVC = presentedVC
        }
        return topVC
    }
    
}

extension UIViewController {
    static var topmostViewController: UIViewController? {
        return UIApplication.shared.keyWindow?.topmostViewController
    }

    var topmostViewController: UIViewController? {
        return presentedViewController?.topmostViewController ?? self
    }
}

extension UIWindow {
    var topmostViewController: UIViewController? {
        return rootViewController?.topmostViewController
    }
}

import SwiftUI

extension UIView {
    func openNewView<Content: View>(destination: Content) {
        // Create a SwiftUI view that acts as the destination of the navigation
        let hostingController = UIHostingController(rootView: destination)

        // Use a UIKit mechanism to present the new view (like a Navigation Controller)
        if let viewController = self.findViewController() {
            // Make sure we're inside a navigation controller
            if let navigationController = viewController.navigationController {
                navigationController.pushViewController(hostingController, animated: true)
            } else if let navigationController = viewController.children.first as? UINavigationController {
                navigationController.pushViewController(hostingController, animated: true)
            } else {
                // If we're not in a navigation stack, present the new view modally
                viewController.modalPresentationStyle = .overCurrentContext
                viewController.present(hostingController, animated: true, completion: nil)
            }
        }
    }

    // Utility method to find the UIViewController hosting the view
    private func findViewController() -> UIViewController? {
        var nextResponder: UIResponder? = self
        while nextResponder != nil {
            nextResponder = nextResponder?.next
            if let viewController = nextResponder as? UIViewController {
                return viewController
            }
        }
        return nil
    }
    
}
