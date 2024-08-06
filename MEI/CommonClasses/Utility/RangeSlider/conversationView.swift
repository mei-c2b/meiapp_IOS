//
//  conversationView.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct conversationView: View {
    
    var rangeValue: ClosedRange<Double> //= 20.0...80.0
    
    @Binding var lowerRange: Double
    @Binding var upperRange: Double
    
    
    var leftKnobWidth: Double = 28
    var leftKnobHeight: Double = 28
    var rightKnobWidth: Double = 28
    var rightKnobHeight: Double = 28
    
 
    var leftKnobColor = Color.clear
    var rightKnobColor = Color.clear
    
    var trackColor = Color.DesignSystem.Divider
    var activeTrackColor = Color.DesignSystem.Active
    var trackWidth: Double
    var trackHeight: Double
    
//    var leftKnobImage: Image = Image(systemName: "circle.dashed.inset.filled")
//    var rightKnobImage: Image = Image(systemName: "circle.dashed.inset.filled")
    
//    @State var rangeOffset: offse
//    var rangeWidthValue: Measurement<UnitLength> {
//
//    }

    var body: some View {
        VStack {
            /// `Slider` track view
            ZStack(alignment: .leading) {
                // background track view
                track
                // selected track view
//                activeTrack
                knob
            }
        }
        .frame(height: 30)
    }
    
    private func lowerBoundWidth() -> Double {
        let width = (lowerRange)*trackWidth
        return width
    }
    private func upperBoundWidth() -> Double {
        let width = (upperRange)*trackWidth
        return width
    }
    private func rangeBoundWidth() -> Double {
        let width = upperBoundWidth() - lowerBoundWidth()
        return width
    }
    
    var track: some View {
        Capsule()
            .fill(trackColor)
            .frame(width: trackWidth, height: trackHeight)
//            .readSize { size in
//                trackWidth = size.width
//            }
    }
    var activeTrack: some View {
        Rectangle()
            .fill(activeTrackColor)
//            .frame(width: rangeBoundWidth(), height: trackHeight)
//            .offset(x: lowerBoundWidth())
    }
    var knob: some View {
        VStack(spacing: 0) {
            // minimum value glob view
            leftKnobView
                .onTapGesture {
                    print("A value.location.x: \(2)")
                }
            // maximum value glob view
            rightKnobView
                .onTapGesture {
                    print("B value.location.x: \(2)")
                }
        }
        .frame(width: trackWidth)
    }
    
   private var leftKnobView: some View {
        Circle()
            .fill(leftKnobColor)
            .shadow(color: Color.black.opacity(0.2), radius: 12, x: 0, y: 6)
            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 0.5)
            .frame(width: leftKnobWidth, height: leftKnobHeight)
            .offset(x: 200)
            .offset(y:100)
            .gesture(DragGesture().onChanged({ value in
                /// drag validation
//                if value.location.x >= 0 && value.location.x <= scaleMaxValue {
//                    scaleMinValue = value.location.x
//                    print("scaleMinValue :",scaleMinValue)
//                    minRange()
//                }
            })
            )
            .overlay {
//                self.leftKnobImage
                Image(systemName: "circle.dashed.inset.filled")
                    .aspectRatio(contentMode: .fit)
                    .frame(width: leftKnobWidth, height: leftKnobHeight)
//                    .offset(x: scaleMinValue)
                    .allowsHitTesting(false)
            }

    }
    
    private var rightKnobView: some View {
        Circle()
            .fill(rightKnobColor)
            .shadow(color: Color.black.opacity(0.2), radius: 12, x: 0, y: 6)
            .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 0.5)
            .frame(width: rightKnobWidth, height: rightKnobHeight)
            .offset(x: upperBoundWidth())
            .gesture(DragGesture().onChanged({ value in
                /// drag validation
                print("A value.location.x: \(value.location.x)")
                if value.location.x <= trackWidth && value.location.x >= lowerBoundWidth() {
                    
                    let width = (value.location.x/trackWidth)*rangeValue.upperBound
                    upperRange = width
                    
                }
            })
            )
            .overlay {
//                self.rightKnobImage
                Image(systemName: "circle.dashed.inset.filled")
                    .aspectRatio(contentMode: .fit)
                    .frame(width: rightKnobWidth, height: rightKnobHeight)
//                    .offset(x: scaleMaxValue)
                    .allowsHitTesting(false)
            }
    }
    
    
//    private func minRange() -> CGFloat {
//            let trackWidth = barWidth
//            let minThumbPositionWidth = scaleMinValue
//            
//            let percentageMinThumbPosition = (100 * minThumbPositionWidth)/trackWidth
//            let minRange = (percentageMinThumbPosition*100)/slideMaxRange
////            let actualRange = barWidth - scaleMinValue
////            let minRange = (percentageMinThumbPosition * actualRange)/100
//      
//            self.minValue = minRange
//        print("minValue: ",minValue)
//            return minRange
//        }
        
//        private func maxRange() -> CGFloat {
//            let trackWidth = barWidth
//            let maxThumbPositionWidth = barWidth - abs(scaleMaxValue)
//            
//            let percentageMaxThumbPosition = (100 * maxThumbPositionWidth)/trackWidth
//            
//            let maxRange = slideMaxRange-(percentageMaxThumbPosition/slideMaxRange)
////            let actualRange = barWidth - scaleMaxValue
////            let maxRange = (percentageMaxThumbPosition * actualRange)/100
//         
//            self.maxValue = maxRange
//            print("maxValue: ",maxValue)
//            return maxRange
//        }
    
}

//#Preview {
//    @State var testrange: ClosedRange<Double> = 20...80
//    @State var min: Double = 0
//    @State var max: Double = 100
//    conversationView(rangeValue: testrange, lowerRange: $min, upperRange: $max, trackWidth: 300, trackHeight: 8)
//}


struct NewSlider3: View {

    let testrange: ClosedRange<Double> = 0...120
    @State var mins: Double = 20
    @State var maxs: Double = 80
    
    var body: some View {
        VStack {
            conversationView(rangeValue: testrange, lowerRange: $mins, upperRange: $maxs, trackWidth: 300, trackHeight: 8.0)
                .padding(20)
        }
        .background(.indigo)
    }
}

#Preview {
    NewSlider3()
}
