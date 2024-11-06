//
//  DavSlider.swift
//  MEI
//
//  Created by Visions  IOS on 08/08/24.
//

import SwiftUI

struct DavSlider: View {
    
    var rangeValue: ClosedRange<Double>
    @State private var rangeValues: ClosedRange<Double> = 0...10
    
    @Binding var slideValue: Double
    @State private var slideValues: Double = 0
    
    @State private var knobWidth: Double = 21.0
    @State private var knobHeight: Double = 21.0
    
 
    var knobColor = Color.clear
    
    var trackColor = Color.DesignSystem.Divider
    var activeTrackColor = Color.DesignSystem.Active
    @State private var trackWidth: Double = 0.0
    var trackHeight: Double
    
    @State private var knobXOffset: Double = 0
    
    var knobImage: Image = Image(systemName: "circle.dashed.inset.filled")
    var thumbShadowColor: Color = Color.clear
    
    var onRangeSubmit: ((Double)->Void)?

    var body: some View {
        ZStack(alignment: .leading) {
            track
            activeTrack
            knob
        }
        .readSize { size in
            self.trackWidth = size.width
        }
        .onAppear{
            rangeValues = 0...(rangeValue.upperBound-rangeValue.lowerBound)
            if slideValue >= rangeValue.lowerBound {
                slideValues = slideValue-rangeValue.lowerBound
            }
            //knob
            let lowerValuePercentage : Double = (slideValues * 100)/rangeValues.upperBound
            let knobXOffset = (lowerValuePercentage * (trackWidth-knobWidth))/100
            self.knobXOffset = knobXOffset
        }
    }
    
    private func slideValues(_ valueLocationX: Double) {
        let actualTrackWidth = (trackWidth - knobWidth)
        if valueLocationX <= actualTrackWidth && valueLocationX >= 0 {
            let leftKnobXOffsetPercentage = (valueLocationX*100)/actualTrackWidth
            let slideValues = (leftKnobXOffsetPercentage*rangeValues.upperBound)/100
            self.slideValues = slideValues
            self.slideValue = slideValues+rangeValue.lowerBound
        } else if valueLocationX < rangeValues.lowerBound {
            self.slideValues = rangeValues.lowerBound
            self.slideValue = rangeValue.lowerBound
        } else if valueLocationX > rangeValues.upperBound {
            self.slideValues = rangeValues.upperBound
            self.slideValue = rangeValue.upperBound
        }
        
        let lowerValuePercentage : Double = (self.slideValues * 100)/rangeValues.upperBound
        let knobXOffset = (lowerValuePercentage * actualTrackWidth)/100
        
        self.knobXOffset = knobXOffset
    }
    
    var track: some View {
        Capsule()
            .fill(trackColor)
            .frame(height: trackHeight)
            
    }
    var activeTrack: some View {
        Capsule()
            .fill(activeTrackColor)
            .frame(width: knobXOffset + knobWidth, height: trackHeight)
    }
    
    var knob: some View {
        Circle()
            .fill(knobColor)
            .frame(width: knobWidth,height: knobHeight)
            .offset(x: knobXOffset, y: 0)
            .overlay {
                knobImage
                    .aspectRatio(contentMode: .fit)
                    .offset(x: knobXOffset, y: 0)
                    .frame(width: knobWidth,height: knobHeight)
            }
            .gesture(
                DragGesture().onChanged({ value in
                    self.slideValues(value.location.x)
                }).onEnded({ value in
                    onRangeSubmit?(slideValue)
                })
            )
            .shadow(color:thumbShadowColor, radius: 4, x:0, y:0)
            
    }

}

//#Preview {
//    let rangeValues: ClosedRange<Double> = 0...200
//    @State var value: Double = 20
//    DavSlider(rangeValues: rangeValues, slideValues: $value, trackHeight: 8)
//}

//Example use of DavSlider
struct ExampleDavSlider: View {

    let rangeValue: ClosedRange<Double> = 50...200
    @State var value: Double = 20
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("slide value: \(value, specifier: "%.2f")")
            DavSlider(rangeValue: rangeValue, slideValue: $value, trackHeight: 8)
        }
        .padding(20)
    }
}

#Preview {
    ExampleDavSlider()
}
