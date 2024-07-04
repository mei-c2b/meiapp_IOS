//
//  NoNetworkView.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

struct NoNetworkView: View {
    
    var body: some View {
        VStack {
//            Text("We're not connected to the Internet.")
            Text("Network connection seems to be offline.")
                  .bold()
        }
    }
    
}
