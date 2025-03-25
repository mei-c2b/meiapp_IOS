//
//  DemoRangeView.swift
//  MEI
//
//  Created by Visions  IOS on 10/12/24.
//
//
//import SwiftUI
//import MultiSlider
//
//struct MultiValueSliderDemo: View {
//    @State private var doubleValue: [CGFloat] = [0.0, 2000.0]
//    @State private var tripleValue: [CGFloat] = [1, 3, 5]
//
//    var body: some View {
//        VStack(alignment: .center) {
//            Text("\(doubleValue[0])")
//            Text("\(doubleValue[1])")
//            MultiValueSlider(
////                value: $doubleValue,
////                maximumValue: 5,
////                valueLabelPosition: .right,
////                orientation: .vertical,
////                valueLabelColor: .systemGreen,
////                valueLabelFont: .boldSystemFont(ofSize: 20),
////                trackWidth: 12
//                
//                
//                value: $doubleValue,
//                maximumValue: 2000.0,
////                snapStepSize: 0.0,
//                orientation: .horizontal,
//                outerTrackColor: .gray,
////                valueLabelColor: .systemGreen,
//                valueLabelColor: .systemGreen,
//                
//                thumbImage: UIImage(resource: .iconSliderThumb), //icon_slider_thumb
//                trackWidth: 8,
//                distanceBetweenThumbs: 1.0,
//                keepsDistanceBetweenThumbs: false
//            )
//            .accentColor(.red)
////            .thumbTintColor(.red)
////            .snapImage(.init(systemName: "line.diagonal"))
//            .frame(width: 320)
//            .scaledToFit()
//
//            MultiValueSlider(
//                value: $tripleValue,
//                maximumValue: 5,
//                valueLabelPosition: .top,
//                orientation: .horizontal
//            )
//            .accentColor(.purple)
//
//            HStack {
//                MultiValueSlider(
//                    value: $doubleValue,
//                    maximumValue: 5,
//                    valueLabelPosition: .right,
//                    orientation: .vertical,
//                    valueLabelColor: .systemGreen,
//                    valueLabelFont: .boldSystemFont(ofSize: 20),
//                    trackWidth: 12
//                )
//                .snapValues([0.5, 1, 2, 3, 0.2])
//                .snapImage(snapImage)
//                .accentColor(.green)
//
//                MultiValueSlider(
//                    value: $tripleValue,
//                    maximumValue: 5,
//                    orientation: .vertical,
//                    outerTrackColor: .lightGray,
//                    trackWidth: 12
//                )
//                .thumbTintColor(.blue)
//            }
//        }
//        .padding()
//    }
//
//    let snapImage = UIImage(
//        systemName: "minus",
//        withConfiguration: UIImage.SymbolConfiguration(pointSize: 30)
//            .applying(UIImage.SymbolConfiguration(weight: .black))
//    )?
//        .withTintColor(.darkGray, renderingMode: .alwaysOriginal)
//}
//
//#Preview {
//    MultiValueSliderDemo()
//}
