//
//  DavRangeSlider.swift
//  MEI
//
//  Created by Visions  IOS on 06/08/24.
//

import SwiftUI

struct DavRangeSlider: View {
    
    var rangeValue: ClosedRange<Double>
    
    @Binding var lowerRange: Double
    @Binding var upperRange: Double
    
    
    @State private var leftKnobWidth: Double = 21.0
    @State private var leftKnobHeight: Double = 21.0
    @State private var rightKnobWidth: Double = 21.0
    @State private var rightKnobHeight: Double = 21.0
    
 
    var leftKnobColor = Color.clear
    var rightKnobColor = Color.clear
    
    var trackColor = Color.DesignSystem.Divider
    var activeTrackColor = Color.DesignSystem.Active
    @State private var trackWidth: Double = 0.0
    var trackHeight: Double
    
    @State private var leftKnobXOffset: Double = 0
    @State private var rightKnobXOffset: Double = 0
    
    var leftKnobImage: Image = Image(systemName: "circle.dashed.inset.filled")
    var rightKnobImage: Image = Image(systemName: "circle.dashed.inset.filled")
    
//    var isActiveThumbShadow: Bool = true
    var thumbShadowColor: Color = Color.clear

    var body: some View {
        ZStack(alignment: .leading) {
          
                track
                    .zIndex(0)
            
            activeTrack
//                .padding(.leading, leftKnobWidth/2)
         
                knobLeft
//                .padding(.leading, -(leftKnobWidth/2))
                    .zIndex(1)
                knobRight
//                .padding(.trailing, (leftKnobWidth/2))
           
                
            
        }
        .readSize { size in
            self.trackWidth = size.width
        }
        .onAppear{
//            //left
//            let lowerValuePercentage : Double = ((lowerRange-rangeValue.lowerBound) * 100)/(rangeValue.upperBound-rangeValue.lowerBound)
//            let leftKnobXOffset = (lowerValuePercentage * (trackWidth-(leftKnobWidth + rightKnobWidth)))/100
////            let leftKnobXOffset = (lowerValuePercentage * (trackWidth-(leftKnobWidth)))/100
//            
//            self.leftKnobXOffset = leftKnobXOffset
//            
            //right
            let upperValuePercentage : Double = ((upperRange-rangeValue.lowerBound) * 100)/(rangeValue.upperBound-rangeValue.lowerBound)
            let rightKnobXOffset = (upperValuePercentage * (trackWidth-(leftKnobWidth + rightKnobWidth)))/100
//            let rightKnobXOffset = (upperValuePercentage * (trackWidth-(rightKnobWidth)))/100
            
            self.rightKnobXOffset = rightKnobXOffset
        }
    }
    
//    private func lowerRange(_ valueLocationX: Double) {
////        let actualTrackWidth = trackWidth - (leftKnobWidth + rightKnobWidth)
//        let actualTrackWidth = trackWidth - (leftKnobWidth)
//        if valueLocationX <= actualTrackWidth && valueLocationX >= 0 && valueLocationX <= rightKnobXOffset {
//            let leftKnobXOffsetPercentage = (valueLocationX*100)/actualTrackWidth
//            let lowerRange = (leftKnobXOffsetPercentage*rangeValue.upperBound)/100
//            self.lowerRange = lowerRange
//        } else if valueLocationX < actualTrackWidth {
//            self.lowerRange = rangeValue.lowerBound
////        } else if valueLocationX > rangeValue.lowerBound {
////            self.lowerRange = rangeValue.upperBound
//        } else if valueLocationX > actualTrackWidth {
//            self.lowerRange = self.upperRange
//        }
//        
//        let lowerValuePercentage : Double = ((self.lowerRange-rangeValue.lowerBound) * 100)/rangeValue.upperBound
//        let leftKnobXOffset = (lowerValuePercentage * actualTrackWidth)/100
//        
//        self.leftKnobXOffset = leftKnobXOffset
//    }
    
    private func upperRange(_ valueLocationX: Double) {
//        let actualTrackWidth = trackWidth - (leftKnobWidth + rightKnobWidth)
        let actualTrackWidth = trackWidth - (rightKnobWidth)
        if valueLocationX <= actualTrackWidth && valueLocationX >= 0 && valueLocationX >= leftKnobXOffset {
            let rightKnobXOffsetPercentage = (valueLocationX*100)/actualTrackWidth
            let upperRange = (rightKnobXOffsetPercentage*rangeValue.upperBound)/100
            self.upperRange = upperRange
        } else  if valueLocationX <= actualTrackWidth && valueLocationX >= 0 && valueLocationX <= leftKnobXOffset {
//            let rightKnobXOffsetPercentage = (valueLocationX*100)/actualTrackWidth
//            let upperRange = (rightKnobXOffsetPercentage*rangeValue.upperBound)/100
            self.upperRange = self.lowerRange
        } else if valueLocationX > actualTrackWidth {
            self.upperRange = rangeValue.upperBound
//        } else if valueLocationX < rangeValue.upperBound {
//            self.upperRange = rangeValue.lowerBound
        } else if valueLocationX < actualTrackWidth {
            self.upperRange = self.lowerRange
        }
        
        let upperValuePercentage : Double = ((upperRange-rangeValue.lowerBound) * 100)/rangeValue.upperBound
        let rightKnobXOffset = (upperValuePercentage * actualTrackWidth)/100
        
        self.rightKnobXOffset = rightKnobXOffset // + (leftKnobWidth > rightKnobWidth ? leftKnobWidth : rightKnobWidth)
    }
    
    var track: some View {
        Capsule()
            .fill(trackColor)
            .frame(height: trackHeight)
            
    }
    var activeTrack: some View {
        Rectangle()
            .fill(activeTrackColor)
            .frame(width: (((rightKnobXOffset - leftKnobXOffset) + (rightKnobWidth/2)) - leftKnobWidth/2), height: trackHeight)
            .offset(x: (leftKnobXOffset + (leftKnobWidth/2)), y: 0)
    }
    
    var knobLeft: some View {
        Circle()
            .fill(leftKnobColor)
            .frame(width: leftKnobWidth,height: leftKnobHeight)
            .offset(x: leftKnobXOffset, y: 0)
            .overlay {
                leftKnobImage
                    .aspectRatio(contentMode: .fit)
                    .offset(x: leftKnobXOffset, y: 0)
                    .frame(width: leftKnobWidth,height: leftKnobHeight)
            }
            .gesture(
                DragGesture().onChanged({ value in
//                    self.lowerRange(value.location.x)
                })
            )
            .shadow(color:thumbShadowColor, radius: 4, x:0, y:0)
            
    }

    var knobRight: some View {
        Circle()
            .fill(rightKnobColor)
            .frame(width: rightKnobWidth,height: rightKnobHeight)
            .offset(x: rightKnobXOffset, y: 0)
            .overlay {
                rightKnobImage
                    .aspectRatio(contentMode: .fit)
                    .offset(x: rightKnobXOffset, y: 0)
                    .frame(width: rightKnobWidth,height: rightKnobHeight)
            }
            .gesture(
                DragGesture().onChanged({ value in
                    self.upperRange(value.location.x)
                })
            )
            .shadow(color:thumbShadowColor, radius: 4, x:0, y:0)
            
    }
}

//#Preview {
//    let rangeValue: ClosedRange<Double> = 20...80
//    @State var lower: Double = 0
//    @State var upper: Double = 100
//    DavRangeSlider(rangeValue: rangeValue, lowerRange: $lower, upperRange: $upper, trackHeight: 8)
//}


//Example use of DavRangeSlider
struct ExampleDavRangeSlider: View {

    let rangeValue: ClosedRange<Double> = 0...200
    @State var lower: Double = 20
    @State var upper: Double = 80
    
    var body: some View {
        VStack {
            HStack{
                Text("lower range: \(lower, specifier: "%.2f")")
                Spacer()
                Text("upper range: \(upper, specifier: "%.2f")")
            }
            DavRangeSlider(rangeValue: rangeValue, lowerRange: $lower, upperRange: $upper, trackHeight: 8)
        }
        .padding(20)
    }
}

#Preview {
    ExampleDavRangeSlider()
}
