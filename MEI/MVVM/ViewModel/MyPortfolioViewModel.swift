//
//  MyPortfolioViewModel.swift
//  MEI
//
//  Created by Visions  IOS on 18/07/24.
//

import SwiftUI

class MyPortfolioViewModel: ObservableObject {
    @Published var portfolio: [PortfolioItem] = []
    
    func fetchPortfolio() {
    }
    
}
