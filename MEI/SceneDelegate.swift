//
//  SceneDelegate.swift
//  MEI
//
//  Created by Visions  IOS on 01/10/24.
//

import UIKit
import SwiftUI

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

  var window: UIWindow?
    
     func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
         // This method is called when the scene is first created.
         // Set up the initial UI here.
         if let url = connectionOptions.urlContexts.first?.url {
             print("App opened via Universal Link in SceneDelegate: \(url)")
             // Handle the URL here (e.g., navigate or update state)
         }

         if let windowScene = scene as? UIWindowScene {
             window = UIWindow(windowScene: windowScene)
             let contentView = DashboardView()

             window?.rootViewController = UIHostingController(rootView: contentView)
             window?.makeKeyAndVisible()
         }
     }

     func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
         // Called when the app is opened from a Universal Link.
         if let url = userActivity.webpageURL {
             // Handle the Universal Link URL
             print("Universal Link opened with URL: \(url)")
             
             // Perform navigation or other actions in response to the URL
             // For example, navigate to specific content based on the URL path
             if url.path == "/path/to/content" {
                 // Navigate to the appropriate view
             }
         }
     }
    
//    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
//           if let url = connectionOptions.urlContexts.first?.url {
//               print("App opened via Universal Link in SceneDelegate: \(url)")
//               // Handle the URL here (e.g., navigate or update state)
//           }
//       }


//  func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
//    // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
//    // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
//    // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
//
//    // Create the SwiftUI view that provides the window contents.
//    let contentView = ContentView()
//
//    // Use a UIHostingController as window root view controller.
//    if let windowScene = scene as? UIWindowScene {
//        let window = UIWindow(windowScene: windowScene)
//        window.rootViewController = UIHostingController(rootView: contentView)
//        self.window = window
//        window.makeKeyAndVisible()
//    }
//  }

  func sceneDidDisconnect(_ scene: UIScene) {
    // Called as the scene is being released by the system.
    // This occurs shortly after the scene enters the background, or when its session is discarded.
    // Release any resources associated with this scene that can be re-created the next time the scene connects.
    // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
  }

  func sceneDidBecomeActive(_ scene: UIScene) {
    // Called when the scene has moved from an inactive state to an active state.
    // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
  }

  func sceneWillResignActive(_ scene: UIScene) {
    // Called when the scene will move from an active state to an inactive state.
    // This may occur due to temporary interruptions (ex. an incoming phone call).
  }

  func sceneWillEnterForeground(_ scene: UIScene) {
    // Called as the scene transitions from the background to the foreground.
    // Use this method to undo the changes made on entering the background.
  }

  func sceneDidEnterBackground(_ scene: UIScene) {
    // Called as the scene transitions from the foreground to the background.
    // Use this method to save data, release shared resources, and store enough scene-specific state information
    // to restore the scene back to its current state.
  }


}
