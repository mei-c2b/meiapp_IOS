//
//  FAQView.swift
//  MEI
//
//  Created by Visions  IOS on 09/10/24.
//

import SwiftUI

struct OpenLinkView: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
          NavigationView { // use it if needed
              ZStack {
                  Color.black.ignoresSafeArea()
                  VStack(spacing: 0){
                      WebView(url: "https://developer.apple.com")
                  }
                  .padding()
              }
              .background(.white)
          }
      }

}

#Preview {
    OpenLinkView()
}
