//
//  ContentView.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var networkMonitor: NetworkMonitor
    let data: [String] = ["Apple","Android","iOS","Mac",",Grids are appropriate", "for showing more", "essential data, such as", "photos or album art, in less", "space"]
    
    @State var categoryHeight: CGFloat = 60
  
    var body: some View {
        VStack {
            Text("FelixibleView")
                .fontWeight(Font.Weight.bold)
            GeometryReader { gr in
                FlexibleView(availableWidth: gr.size.width, data: data, spacing: 20, alignment: .leading) { element in
                    Text(element)
                        .font(MeiFontMontserrat.bold(size: 14.0))
                        .fixedSize()
                        
                }.readSize { size in
                    print(size.height)
                    categoryHeight = size.height
                }
            }
            .frame(height: categoryHeight)
            
            
            Text("FelixibleView tredt cjcndcl cdkcld")
                .fontWeight(Font.Weight.bold)
            Text("FelixibleView tredt cjcndcl cdkcld")
                .fontWeight(Font.Weight.bold)
            Text("FelixibleView tredt cjcndcl cdkcld")
                .fontWeight(Font.Weight.bold)
            Text("FelixibleView tredt cjcndcl cdkcld")
                .fontWeight(Font.Weight.bold)
            Spacer()
            Spacer()
        }
    }
    

    
    
}


#Preview {
    ContentView()
}



