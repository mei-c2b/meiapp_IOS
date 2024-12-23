//
//  SharedData.swift
//  MEI
//
//  Created by Visions  IOS on 09/12/24.
//

import SwiftUI

final class SharedData: ObservableObject {
    
    static let shared = SharedData()
    
    @Published var hereSelectedPlace: HereLookup?
    @Published var dropHereSelectedPlace: HereLookup?
}
