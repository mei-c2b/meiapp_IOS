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


//struct Loader: View {
//    
//    @Binding var isLoading: Bool
//    var progress: Double
//    
//    var body: some View {
//        GeometryReader { geometryReader in
//            ZStack {
//                
//                // Background for the progress bar
//                Circle()
//                    .stroke(lineWidth: 20)
//                    .opacity(0.1)
//                    .foregroundColor(.blue)
//                    .frame(width: 44, height: 44.0)
//                
//                // Foreground or the actual progress bar
//                Circle()
//                    .trim(from: 0.0, to: min(progress, 1.0))
//                    .stroke(style: StrokeStyle(lineWidth: 20, lineCap: .round, lineJoin: .round))
//                    .foregroundColor(.blue)
//                    .rotationEffect(Angle(degrees: 270.0))
//                    .animation(.linear, value: progress)
//                    .frame(width: 44, height: 44.0)
//            }
//            .frame(width: geometryReader.size.width, height: geometryReader.size.height)
//        }
//    }
//    
//}

//
//import Foundation
//import SwiftUI
//
//struct ActivityIndicator: View {
//    
//    @State private var isAnimating: Bool = false
//    
//    var body: some View {
//        GeometryReader { (geometry: GeometryProxy) in
//            ForEach(0..<5) { index in
//                Group {
//                    Circle()
//                        .frame(width: geometry.size.width / 5, height: geometry.size.height / 5)
//                        .scaleEffect(calcScale(index: index))
//                        .offset(y: calcYOffset(geometry))
//                }.frame(width: geometry.size.width, height: geometry.size.height)
//                    .rotationEffect(!self.isAnimating ? .degrees(0) : .degrees(360))
//                    .animation(Animation
//                                .timingCurve(0.5, 0.15 + Double(index) / 5, 0.25, 1, duration: 1.5)
//                                .repeatForever(autoreverses: false))
//            }
//        }
//        .aspectRatio(1, contentMode: .fit)
//        .onAppear {
//            self.isAnimating = true
//        }
//    }
//    
//    func calcScale(index: Int) -> CGFloat {
//        return (!isAnimating ? 1 - CGFloat(Float(index)) / 5 : 0.2 + CGFloat(index) / 5)
//    }
//    
//    func calcYOffset(_ geometry: GeometryProxy) -> CGFloat {
//        return geometry.size.width / 10 - geometry.size.height / 2
//    }
//    
//}

