//
//  ContentView.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI



//struct ContentView: View {
//    @EnvironmentObject var networkMonitor: NetworkMonitor
//    let data: [String] = ["Apple","Android","iOS","Mac",",Grids are appropriate", "for showing more", "essential data, such as", "photos or album art, in less", "space"]
//    
//    @State var headerSize: CGSize = CGSizeZero
//  
//    var body: some View {
//        GeometryReader { geometry in
//                  VStack {
//                     
////                      ZStack {
////                          Rectangle()
////                              .fill(Color.blue)
////                              .frame(width: geometry.size.width)
////                              .clipShape(BottomRoundedCorners(radius: 30))
////                              .padding(.top, geometry.safeAreaInsets.top)
////                              .background(Color.white)
//                        
//                          VStack{
//                          }
//                          .overlay(content: {
//                              VStack(content: {
//                                  Text("test case")
//                                  Text("test case")
//                                  Text("test case")
//                                  Text("test case")
//                                  Text("test case")
//                                  Button {
//                                      print("test case")
//                                  } label: {
//                                      Text("test")
//                                  }
//
//
//                              })
//                              .readSize(onChange: { size in
//                                  headerSize = size
//                              })
////                              .fill(Color.green)
//                              .frame(width: geometry.size.width)
//                              .padding(.top, geometry.safeAreaInsets.top)
//                              .background(.yellow)
//                              .clipShape(BottomRoundedCorners(radius: 30))
//                              .edgesIgnoringSafeArea(.top)
//                          })
//                          .frame(width: geometry.size.width, height: headerSize.height-geometry.safeAreaInsets.top)
////                          .padding(.top, geometry.safeAreaInsets.top)
//                          .background(Color.cyan)
////                          .readSize { size in
////                              headerSize = size
////                          }
////                          .frame(height: headerSize.height)
////                      }
//                      Spacer()
//                  }
//              }
////              .
////        edgesIgnoringSafeArea(.all) // To make sure the entire screen is used
//        
//        
////        VStack {
////            Text("FelixibleView")
////                .fontWeight(Font.Weight.bold)
////            GeometryReader { gr in
////                FlexibleView(availableWidth: gr.size.width, data: data, spacing: 20, alignment: .leading) { element in
////                    Text(element)
////                        .font(MeiFontMontserrat.bold(size: 14.0))
////                        .fixedSize()
////                        
////                }.readSize { size in
////                    print(size.height)
////                    categoryHeight = size.height
////                }
////            }
////            .frame(height: categoryHeight)
////            
////            
////            Text("FelixibleView tredt cjcndcl cdkcld")
////                .fontWeight(Font.Weight.bold)
////            Text("FelixibleView tredt cjcndcl cdkcld")
////                .fontWeight(Font.Weight.bold)
////            Text("FelixibleView tredt cjcndcl cdkcld")
////                .fontWeight(Font.Weight.bold)
////            Text("FelixibleView tredt cjcndcl cdkcld")
////                .fontWeight(Font.Weight.bold)
////            Spacer()
////            Spacer()
////        }
//    }
//    
//
//    
//    
//}





//struct TopRoundedCorners: Shape {
//    var radius: CGFloat
//
//    func path(in rect: CGRect) -> Path {
//        var path = Path()
//        let topLeft = CGPoint(x: rect.minX, y: rect.minY)
//        let topRight = CGPoint(x: rect.maxX, y: rect.minY)
//        let bottomLeft = CGPoint(x: rect.minX, y: rect.maxY)
//        let bottomRight = CGPoint(x: rect.maxX, y: rect.maxY)
//
//        path.addArc(center: CGPoint(x: topLeft.x + radius, y: topLeft.y + radius),
//                    radius: radius,
//                    startAngle: .degrees(180),
//                    endAngle: .degrees(270),
//                    clockwise: false)
//
//        path.addLine(to: CGPoint(x: topRight.x - radius, y: topRight.y))
//        path.addArc(center: CGPoint(x: topRight.x - radius, y: topRight.y + radius),
//                    radius: radius,
//                    startAngle: .degrees(270),
//                    endAngle: .degrees(360),
//                    clockwise: false)
//
//        path.addLine(to: CGPoint(x: bottomRight.x, y: bottomRight.y))
//        path.addLine(to: CGPoint(x: bottomLeft.x, y: bottomLeft.y))
//        path.addLine(to: CGPoint(x: topLeft.x, y: topLeft.y + radius))
//        path.closeSubpath()
//
//        return path
//    }
//}

//struct BottomRoundedCorners: Shape {
//    var radius: CGFloat
//
//    func path(in rect: CGRect) -> Path {
//        var path = Path()
//        let topLeft = CGPoint(x: rect.minX, y: rect.minY)
//        let topRight = CGPoint(x: rect.maxX, y: rect.minY)
//        let bottomLeft = CGPoint(x: rect.minX, y: rect.maxY)
//        let bottomRight = CGPoint(x: rect.maxX, y: rect.maxY)
//
//        path.move(to: topLeft)
//
//        path.addLine(to: CGPoint(x: topRight.x, y: topRight.y))
//        path.addArc(center: CGPoint(x: bottomRight.x - radius, y: bottomRight.y - radius),
//                    radius: radius,
//                    startAngle: .degrees(0),
//                    endAngle: .degrees(90),
//                    clockwise: false)
//
//        path.addLine(to: CGPoint(x: bottomLeft.x + radius, y: bottomLeft.y))
//        path.addArc(center: CGPoint(x: bottomLeft.x + radius, y: bottomLeft.y - radius),
//                    radius: radius,
//                    startAngle: .degrees(90),
//                    endAngle: .degrees(180),
//                    clockwise: false)
//
//        path.addLine(to: topLeft)
//        path.closeSubpath()
//
//        return path
//    }
//}


//Features
//
//Multiple thumbs
//Range slider (optional) - track color between thumbs different from track color outside thumbs
//Vertical (optional)
//Value labels (optional)
//Snap steps or specific snap values (optional)
//Haptic feedback (optional)
//Configurable thumb image, minimum and maximum images.
//Configurable track width, color, rounding.
//Usage
//
//let slider = MultiSlider()
//slider.minimumValue = 1    // default is 0.0
//slider.maximumValue = 5    // default is 1.0
//
//slider.value = [1, 4.5, 5]
//
//slider.addTarget(self, action: #selector(sliderChanged(_:)), for: .valueChanged) // continuous changes
//slider.addTarget(self, action: #selector(sliderDragEnded(_:)), for: . touchUpInside) // sent when drag ends
//SwiftUI Usage
//
//@State var valueArray: [CGFloat] = [7, 13]
//// ...
//MultiValueSlider(value: $valueArray, minimumValue: 1, maximumValue: 5)
//The properties mentioned below can be used as modifiers, or passed as arguments to the MultiValueSlider initializer. For example:
//
//MultiValueSlider(value: $valueArray, outerTrackColor: .lightGray)
//    .thumbTintColor(.blue)
//Getting multiple thumb values
//
//Use value to get all thumbs values, and draggedThumbIndex to find which thumb was last moved.
//
//func sliderChanged(slider: MultiSlider) {
//    print("thumb \(slider.draggedThumbIndex) moved")
//    print("now thumbs are at \(slider.value)") // e.g., [1.0, 4.5, 5.0]
//}
//Range slider
//
//slider.outerTrackColor = .lightGray // outside of first and last thumbs
//Vertical / horizontal orientation
//
//slider.orientation = .horizontal // default is .vertical
//slider.isVertical = false // same effect, but accessible from Interface Builder
//Value labels
//
//slider.valueLabelPosition = .left // .notAnAttribute = don't show labels
//slider.valueLabelAlternatePosition = true // alternate left and right positions (false by default)
//slider.isValueLabelRelative = true // show differences between thumbs instead of absolute values
//slider.valueLabelFormatter.positiveSuffix = " 𝞵s"
//slider.valueLabelColor = .green
//slider.valueLabelFont = someFont
//For more control over the label text:
//
//slider.valueLabelTextForThumb = { thumbIndex, thumbValue in
//    ["Parasol", "Umbrella"][thumbIndex] + " \(thumbValue)"
//}
//Snap steps
//
//slider.snapStepSize = 0.5 // default is 0.0, i.e. don't snap
//slider.snapValues = [1, 2, 4, 8] // specify specific snap values instead uniform steps
//slider.isHapticSnap = false // default is true, i.e. generate haptic feedback when sliding over snap values
//slider.snapImage = UIImage(systemName: "circle.fill") // default: no image
//Changing Appearance
//
//slider.tintColor = .cyan // color of track
//slider.thumbTintColor = .blue // color of thumbs
//slider.trackWidth = 32
//slider.hasRoundTrackEnds = true
//slider.showsThumbImageShadow = false // wide tracks look better without thumb shadow
//slider.centerThumbOnTrackEnd = true // when thumb value is minimum or maximum, align it's center with the track end instead of its edge
//Images
//
//// add images at the ends of the slider:
//slider.minimumImage = UIImage(named: "clown")
//slider.maximumImage = UIImage(named: "cloud")
//
//// change image for all thumbs:
//slider.thumbImage = UIImage(named: "balloon")
//
//// or let each thumb have a different image:
//slider.thumbViews[0].image = UIImage(named: "ball")
//slider.thumbViews[1].image = UIImage(named: "club")
//
//// expand drag area when using a small thumb image:
//slider.thumbTouchExpansionRadius = 16
//Distance/Overlap Between Thumbs
//
//// allow thumbs to overlap:
//slider.keepsDistanceBetweenThumbs = false
//
//// make thumbs keep a greater distance from each other (default = half the thumb size):
//slider.distanceBetweenThumbs = 3.14
//Disabling/freezing thumbs
//
//slider.disabledThumbIndices = [1, 3]
//Requirements
//
//iOS 9.0+
//Xcode 10
//Installation
//
//CocoaPods:
//
//pod 'MultiSlider'
//Legacy versions:
//
//Swift version    MultiSlider version
//4.0 (Xcode 9.4)    pod 'MiniLayout', '~> 1.2.1'pod 'MultiSlider', '~> 1.6.0'
//3    pod 'MiniLayout', '~> 1.1.0'pod 'MultiSlider', '~> 1.1.2'
//2.3    pod 'MiniLayout', '~> 1.0.1'pod 'MultiSlider', '~> 1.0.1'
//Swift Package Manager:
//
//dependencies: [
//    .package(url: "https://github.com/yonat/MultiSlider", from: "2.1.9")
//]


struct NewSlider: View {
    @State private var lowerValue: CGFloat = 0.2
    @State private var upperValue: CGFloat = 0.8
    
    let trackColor = Color.gray.opacity(0.3)
    let activeColor = Color.blue.opacity(0.5)
    let knobSize: CGFloat = 24.0
    
     var testrange: ClosedRange<Double> = 0...120
    @State var mins: Double = 20
    @State var maxs: Double = 80
    
    var body: some View {
        VStack {
           
            conversationView(rangeValue: testrange, lowerRange: $mins, upperRange: $maxs, trackWidth: 100, trackHeight: 8.0)
                .padding(20)
            Text("Custom Range Selector")
                .font(.title)
                .padding()
            
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(trackColor)
                    .frame(height: 8)
                
                RoundedRectangle(cornerRadius: 8)
                    .fill(activeColor)
                    .frame(width: knobPosition(for: lowerValue), height: 8)
                
                RoundedRectangle(cornerRadius: 8)
                    .fill(activeColor)
                    .frame(width: knobPosition(for: upperValue), height: 8)
                
                RoundedRectangle(cornerRadius: knobSize / 2)
                    .fill(Color.white)
                    .frame(width: knobSize, height: knobSize)
                    .shadow(radius: 2)
                    .offset(x: knobPosition(for: lowerValue) - knobSize / 2, y: 0)
                    .gesture(DragGesture()
                        .onChanged { value in
                            let offset = value.location.x / UIScreen.main.bounds.width
                            self.lowerValue = max(0, min(CGFloat(offset), self.upperValue))
                        }
                    )
                
                RoundedRectangle(cornerRadius: knobSize / 2)
                    .fill(Color.white)
                    .frame(width: knobSize, height: knobSize)
                    .shadow(radius: 2)
                    .offset(x: knobPosition(for: upperValue) - knobSize / 2, y: 0)
                    .gesture(DragGesture()
                        .onChanged { value in
                            let offset = value.location.x / UIScreen.main.bounds.width
                            self.lowerValue = max(0, min(CGFloat(offset), self.upperValue))
                        }
                    )
                
                RoundedRectangle(cornerRadius: knobSize / 2)
                    .fill(Color.white)
                    .frame(width: knobSize, height: knobSize)
                    .shadow(radius: 2)
                    .offset(x: knobPosition(for: upperValue) - knobSize / 2, y: 0)
                    .gesture(DragGesture()
                        .onChanged { value in
                            let offset = value.location.x / UIScreen.main.bounds.width
                            self.upperValue = min(1, max(CGFloat(offset), self.lowerValue))
                        }
                    )
            }
            .padding()
            
            Text("Selected Range: \(Int(lowerValue * 100)) - \(Int(upperValue * 100))")
                .padding()
        }
        .padding()
    }
    
    private func knobPosition(for value: CGFloat) -> CGFloat {
        return value * UIScreen.main.bounds.width
    }
}
//struct NewSlider: View {
//    @State private var rangeValue: ClosedRange<Double> = 20.0...80.0
//    
//    var body: some View {
//        VStack {
//            Text("Range Slider Example")
//                .font(.title)
//                .padding()
//            
//            ZStack {
//                
//                Slider(value: Binding(
//                    get: { self.rangeValue.lowerBound },
//                    set: { self.rangeValue = min($0, self.rangeValue.upperBound)...self.rangeValue.upperBound }
//                ), in: 0...100, step: 1)
//                .zIndex(0)
//                .layoutPriority(1)
//                Slider(value: Binding(
//                    get: { self.rangeValue.upperBound },
//                    set: { self.rangeValue = self.rangeValue.lowerBound...max($0, self.rangeValue.lowerBound) }
//                ), in: 0...100, step: 1)
//                .rotationEffect(Angle(degrees: 180))
//                .zIndex(1)
//            }
//            .padding()
//            
//            HStack {
//                Text("Min: \(Int(rangeValue.lowerBound))")
//                Slider(value: Binding(
//                    get: { self.rangeValue.lowerBound },
//                    set: { self.rangeValue = min($0, self.rangeValue.upperBound)...self.rangeValue.upperBound }
//                ), in: 0...100, step: 1)
//            }
//            .padding()
//            
//            
//            HStack {
//                Text("Max: \(Int(rangeValue.upperBound))")
//                Slider(value: Binding(
//                    get: { self.rangeValue.upperBound },
//                    set: { self.rangeValue = self.rangeValue.lowerBound...max($0, self.rangeValue.lowerBound) }
//                ), in: 0...100, step: 1)
//                .rotationEffect(Angle(degrees: 180))
//            }
//            .padding()
//            
//            Text("Selected Range: \(Int(rangeValue.lowerBound)) - \(Int(rangeValue.upperBound))")
//                .padding()
//        }
//        .padding()
//    }
//}

#Preview {
    NewSlider()
}
