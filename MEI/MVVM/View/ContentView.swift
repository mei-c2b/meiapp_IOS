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
    
    @State var headerSize: CGSize = CGSizeZero
  
    var body: some View {
        GeometryReader { geometry in
                  VStack {
                     
//                      ZStack {
//                          Rectangle()
//                              .fill(Color.blue)
//                              .frame(width: geometry.size.width)
//                              .clipShape(BottomRoundedCorners(radius: 30))
//                              .padding(.top, geometry.safeAreaInsets.top)
//                              .background(Color.white)
                        
                          VStack{
                          }
                          .overlay(content: {
                              VStack(content: {
                                  Text("test case")
                                  Text("test case")
                                  Text("test case")
                                  Text("test case")
                                  Text("test case")
                                  Button {
                                      print("test case")
                                  } label: {
                                      Text("test")
                                  }


                              })
                              .readSize(onChange: { size in
                                  headerSize = size
                              })
//                              .fill(Color.green)
                              .frame(width: geometry.size.width)
                              .padding(.top, geometry.safeAreaInsets.top)
                              .background(.yellow)
                              .clipShape(BottomRoundedCorners(radius: 30))
                              .edgesIgnoringSafeArea(.top)
                          })
                          .frame(width: geometry.size.width, height: headerSize.height-geometry.safeAreaInsets.top)
//                          .padding(.top, geometry.safeAreaInsets.top)
                          .background(Color.cyan)
//                          .readSize { size in
//                              headerSize = size
//                          }
//                          .frame(height: headerSize.height)
//                      }
                      Spacer()
                  }
              }
//              .
//        edgesIgnoringSafeArea(.all) // To make sure the entire screen is used
        
        
//        VStack {
//            Text("FelixibleView")
//                .fontWeight(Font.Weight.bold)
//            GeometryReader { gr in
//                FlexibleView(availableWidth: gr.size.width, data: data, spacing: 20, alignment: .leading) { element in
//                    Text(element)
//                        .font(MeiFontMontserrat.bold(size: 14.0))
//                        .fixedSize()
//                        
//                }.readSize { size in
//                    print(size.height)
//                    categoryHeight = size.height
//                }
//            }
//            .frame(height: categoryHeight)
//            
//            
//            Text("FelixibleView tredt cjcndcl cdkcld")
//                .fontWeight(Font.Weight.bold)
//            Text("FelixibleView tredt cjcndcl cdkcld")
//                .fontWeight(Font.Weight.bold)
//            Text("FelixibleView tredt cjcndcl cdkcld")
//                .fontWeight(Font.Weight.bold)
//            Text("FelixibleView tredt cjcndcl cdkcld")
//                .fontWeight(Font.Weight.bold)
//            Spacer()
//            Spacer()
//        }
    }
    

    
    
}


#Preview {
    ContentView()
}



struct TopRoundedCorners: Shape {
    var radius: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let topLeft = CGPoint(x: rect.minX, y: rect.minY)
        let topRight = CGPoint(x: rect.maxX, y: rect.minY)
        let bottomLeft = CGPoint(x: rect.minX, y: rect.maxY)
        let bottomRight = CGPoint(x: rect.maxX, y: rect.maxY)

        path.addArc(center: CGPoint(x: topLeft.x + radius, y: topLeft.y + radius),
                    radius: radius,
                    startAngle: .degrees(180),
                    endAngle: .degrees(270),
                    clockwise: false)

        path.addLine(to: CGPoint(x: topRight.x - radius, y: topRight.y))
        path.addArc(center: CGPoint(x: topRight.x - radius, y: topRight.y + radius),
                    radius: radius,
                    startAngle: .degrees(270),
                    endAngle: .degrees(360),
                    clockwise: false)

        path.addLine(to: CGPoint(x: bottomRight.x, y: bottomRight.y))
        path.addLine(to: CGPoint(x: bottomLeft.x, y: bottomLeft.y))
        path.addLine(to: CGPoint(x: topLeft.x, y: topLeft.y + radius))
        path.closeSubpath()

        return path
    }
}

struct BottomRoundedCorners: Shape {
    var radius: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let topLeft = CGPoint(x: rect.minX, y: rect.minY)
        let topRight = CGPoint(x: rect.maxX, y: rect.minY)
        let bottomLeft = CGPoint(x: rect.minX, y: rect.maxY)
        let bottomRight = CGPoint(x: rect.maxX, y: rect.maxY)

        path.move(to: topLeft)

        path.addLine(to: CGPoint(x: topRight.x, y: topRight.y))
        path.addArc(center: CGPoint(x: bottomRight.x - radius, y: bottomRight.y - radius),
                    radius: radius,
                    startAngle: .degrees(0),
                    endAngle: .degrees(90),
                    clockwise: false)

        path.addLine(to: CGPoint(x: bottomLeft.x + radius, y: bottomLeft.y))
        path.addArc(center: CGPoint(x: bottomLeft.x + radius, y: bottomLeft.y - radius),
                    radius: radius,
                    startAngle: .degrees(90),
                    endAngle: .degrees(180),
                    clockwise: false)

        path.addLine(to: topLeft)
        path.closeSubpath()

        return path
    }
}
