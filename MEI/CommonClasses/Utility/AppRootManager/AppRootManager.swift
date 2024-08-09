//
//  AppRootManager.swift
//  MEI
//
//  Created by Visions  IOS on 09/08/24.
//

import Foundation

final class AppRootManager: ObservableObject {
    
    @Published var currentRoot: eAppRoots = .splash
    
    enum eAppRoots {
        case splash
        case authentication
        case home
    }
}
