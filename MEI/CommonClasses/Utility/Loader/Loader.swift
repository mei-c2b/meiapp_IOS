//
//  Loader.swift
//  MEI
//
//  Created by Visions  IOS on 23/09/24.
//


import SwiftUI

struct SpinnerView: View {
  var body: some View {
      GeometryReader { geometryReader in
          ZStack {
              ProgressView()
                  .progressViewStyle(CircularProgressViewStyle(tint: .red))
                  .scaleEffect(2.0, anchor: .center) // Makes the spinner larger
                  .onAppear {
                      DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                          // Simulates a delay in content loading
                          // Perform transition to the next view here
                      }
                  }
          }
          .frame(width: geometryReader.size.width, height: geometryReader.size.height)
          .background(.black.opacity(0.4))
      }
  }
}
