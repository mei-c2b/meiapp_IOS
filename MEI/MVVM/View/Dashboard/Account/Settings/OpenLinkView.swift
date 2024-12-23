//
//  FAQView.swift
//  MEI
//
//  Created by Visions  IOS on 09/10/24.
//

import SwiftUI

struct OpenLinkView: View {
    @Environment(\.dismiss) var dismiss
//    @StateObject var store = Store()
    var titleString: String = "OpenLink Title"
    
    @State var isNavigatedBack: Bool = false
    var body: some View {
//          NavigationView { // use it if needed
                VStack(spacing: 0){
                        VStack(spacing:0) {
                            HStack(spacing:0) {
                                Button(action: { dismiss() }) {
                                    ZStack {
                                        Image(.iconBack)
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 6,height: 11)
                                    }
                                    .frame(width: 20,height: 20)
                                }
                                .frame(width: 20,height: 20)
                                Text(titleString)
                                    .font(MeiFontMontserrat.bold(size: 16.0))
                                    .foregroundColor(MeiColor.black)
                                    .lineLimit(1)
                                    .frame(maxWidth: .infinity)
                                Spacer().frame(width: 20)
                            }
                            .padding(.horizontal, 20)
                        }
                        .frame(height: 60)
                      WebView(url: "https://developer.apple.com",
                                    onPageFinished: {
                                        print("Page finished loading!")
                                    },
                                    onPageFailed: { error in
                                        print("Failed to load page: \(error.localizedDescription)")
                                    },onBackButtonPressed: {
                                         print("Back button pressed!")
                                         // Call your custom function here
                                    })
              }
              .background(.white)
              .navigationBarHidden(true)
//              .onAppear{
//                  Task {
//                     await store.requestProducts()
//                  }
//              }
      }

}

#Preview {
    OpenLinkView()
}
