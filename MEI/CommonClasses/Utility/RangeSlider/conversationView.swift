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
    
    
    var leftKnobWidth: Double = 20
    var leftKnobHeight: Double = 20
    var rightKnobWidth: Double = 28
    var rightKnobHeight: Double = 28
    
 
    var leftKnobColor = Color.clear
    var rightKnobColor = Color.clear
    
    var trackColor = Color.DesignSystem.Divider
    var activeTrackColor = Color.DesignSystem.Active
    @State private var trackWidth: Double = 0.0
    var trackHeight: Double
    
    @State private var leftKnobXOffset: Double = 0
    @State private var rightKnobXOffset: Double = 0
    
//    var leftKnobImage: Image = Image(systemName: "circle.dashed.inset.filled")
//    var rightKnobImage: Image = Image(systemName: "circle.dashed.inset.filled")
    
//    @State var rangeOffset: offse
//    var rangeWidthValue: Measurement<UnitLength> {
//
//    }

    var body: some View {
        ZStack(alignment: .leading) {
          
                track
                    .zIndex(0)
            knobLeft
                    .zIndex(1)
            knobRight
                
            
        }
        .readSize { size in
            self.trackWidth = size.width
        }
        .onAppear{
            //left
            let lowerValuePercentage : Double = (lowerRange * 100)/rangeValue.upperBound
            let leftKnobXOffset = (lowerValuePercentage * (trackWidth-(leftKnobWidth/2)))/100
            
            self.leftKnobXOffset = leftKnobXOffset
            
            //right
            let upperValuePercentage : Double = (upperRange * 100)/rangeValue.upperBound
            let rightKnobXOffset = (upperValuePercentage * (trackWidth-(rightKnobWidth/2)))/100
            
            self.rightKnobXOffset = rightKnobXOffset
        }
    }
    
    private func lowerRange(_ valueLocationX: Double) {
        let actualTrackWidth = trackWidth-(leftKnobWidth/2)
        if valueLocationX <= actualTrackWidth && valueLocationX >= 0 {
            let leftKnobXOffsetPercentage = (valueLocationX*100)/actualTrackWidth
            let lowerRange = (leftKnobXOffsetPercentage*rangeValue.upperBound)/100
            self.lowerRange = lowerRange
        } else if valueLocationX < rangeValue.lowerBound {
            self.lowerRange = rangeValue.lowerBound
        }
        
        let lowerValuePercentage : Double = (self.lowerRange * 100)/rangeValue.upperBound
        let leftKnobXOffset = (lowerValuePercentage * actualTrackWidth)/100
        
        self.leftKnobXOffset = leftKnobXOffset
    }
    
    private func upperRange(_ valueLocationX: Double) {
        let actualTrackWidth = trackWidth-(rightKnobWidth/2)
        if valueLocationX <= actualTrackWidth && valueLocationX >= 0 {
            let rightKnobXOffsetPercentage = (valueLocationX*100)/actualTrackWidth
            let upperRange = (rightKnobXOffsetPercentage*rangeValue.upperBound)/100
            self.upperRange = upperRange
        } else if valueLocationX > rangeValue.upperBound {
            self.upperRange = rangeValue.upperBound
        }
        
        let upperValuePercentage : Double = (upperRange * 100)/rangeValue.upperBound
        let rightKnobXOffset = (upperValuePercentage * actualTrackWidth)/100
        
        self.rightKnobXOffset = rightKnobXOffset
    }
    
    var track: some View {
        Capsule()
            .frame(height: trackHeight)
            
    }
//    var activeTrack: some View {}
    var knobLeft: some View {
        Circle()
            .fill(.green)
            .frame(width: leftKnobWidth,height: leftKnobHeight)
            .offset(x: leftKnobXOffset, y: 0)
            .overlay {
                Image(.iconSliderThumb)
                    .aspectRatio(contentMode: .fit)
                    .offset(x: leftKnobXOffset, y: 0)
                    .frame(width: leftKnobWidth,height: leftKnobHeight)
            }
            .gesture(
                DragGesture().onChanged({ value in
                    self.lowerRange(value.location.x)
                })
            )
            
    }

    var knobRight: some View {
        Circle()
            .fill(.green)
            .frame(width: leftKnobWidth,height: leftKnobHeight)
            .offset(x: rightKnobXOffset, y: 0)
            .overlay {
                Image(.iconSliderThumb)
                    .aspectRatio(contentMode: .fit)
                    .offset(x: rightKnobXOffset, y: 0)
                    .frame(width: rightKnobWidth,height: rightKnobHeight)
            }
            .gesture(
                DragGesture().onChanged({ value in
                    self.upperRange(value.location.x)
                })
            )
            
    }
}

//#Preview {
//    let rangeValue: ClosedRange<Double> = 20...80
//    @State var lower: Double = 0
//    @State var upper: Double = 100
//    conversationView(rangeValue: rangeValue, lowerRange: $lower, upperRange: $upper, trackWidth: 300, trackHeight: 8)
//}


struct NewSlider3: View {

    let rangeValue: ClosedRange<Double> = 0...200
    @State var lower: Double = 20
    @State var upper: Double = 80
    
    var body: some View {
        VStack {
            Text("lower value: \(lower)")
            Text("upper value: \(upper)")
            conversationView(rangeValue: rangeValue, lowerRange: $lower, upperRange: $upper, trackHeight: 8)
                .padding(20)
        }
        .background(.indigo)
    }
}

#Preview {
    NewSlider3()
}
