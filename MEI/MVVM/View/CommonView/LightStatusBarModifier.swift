//
//  LightStatusBarModifier.swift
//  MEI
//
//  Created by Visions  IOS on 19/03/25.
//

import UIKit
import SwiftUI

extension View {
     func enableLightStatusBar(viewName:ViewIdentifier){
         let viewNameArray: [ViewIdentifier] = [.ChatListView, .AccountView, .PlacedOrdersView, .ReceivedOrdersView, .SupplierDetailsView, .ChoosebyCategoryView, .HereAddressAutoCompleteView, .HomeView, .ServiceSupplierView, .ReferAndEarnView]
         
         let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene
         let window = windowScene?.windows.first
         
         if viewNameArray.contains(viewName) == true {
             UIApplication.shared.statusBarStyle = .lightContent
//             window?.rootViewController?.overrideUserInterfaceStyle = .light
//             SceneDelegate.shared?.window?.windowScene?.statusBarManager?.statusBarStyle = .lightContent
         }
         else {
             UIApplication.shared.statusBarStyle = .darkContent
//             window?.rootViewController?.overrideUserInterfaceStyle = .dark
         }
    }
    
}

