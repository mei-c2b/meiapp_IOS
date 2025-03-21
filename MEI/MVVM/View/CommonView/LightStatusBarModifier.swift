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
         let viewNameArray: [ViewIdentifier] = [.ChatListView, .AccountView, .PlacedOrdersView, .ReceivedOrdersView, .SupplierDetailsView, .ChoosebyCategoryView, .HereAddressAutoCompleteView, .HomeView, .ServiceSupplierView]
         if viewNameArray.contains(viewName) == true {
             UIApplication.shared.statusBarStyle = .lightContent
         }
         else {
             UIApplication.shared.statusBarStyle = .darkContent
         }
    }
}
