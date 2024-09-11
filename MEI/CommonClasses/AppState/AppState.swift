//
//  AppState.swift
//  MEI
//
//  Created by Visions  IOS on 10/09/24.
//

import Combine
import Foundation

class AppState: ObservableObject {
    static let shared = AppState()

    @Published var gameID = UUID()
}
