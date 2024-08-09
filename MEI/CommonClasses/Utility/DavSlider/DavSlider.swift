//
//  DavSlider.swift
//  MEI
//
//  Created by Visions  IOS on 08/08/24.
//

import SwiftUI

struct DavSlider: View {
    
    var rangeValue: ClosedRange<Double>
    
    @Binding var slideValue: Double
    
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
            //knob
            let lowerValuePercentage : Double = (slideValue * 100)/rangeValue.upperBound
            let knobXOffset = (lowerValuePercentage * (trackWidth-knobWidth))/100
            self.knobXOffset = knobXOffset
        }
    }
    
    private func slideValue(_ valueLocationX: Double) {
        let actualTrackWidth = (trackWidth - knobWidth)
        if valueLocationX <= actualTrackWidth && valueLocationX >= 0 {
            let leftKnobXOffsetPercentage = (valueLocationX*100)/actualTrackWidth
            let slideValue = (leftKnobXOffsetPercentage*rangeValue.upperBound)/100
            self.slideValue = slideValue
        } else if valueLocationX < rangeValue.lowerBound {
            self.slideValue = rangeValue.lowerBound
        } else if valueLocationX > rangeValue.upperBound {
            self.slideValue = rangeValue.upperBound
        }
        
        let lowerValuePercentage : Double = (self.slideValue * 100)/rangeValue.upperBound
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
                    self.slideValue(value.location.x)
                })
            )
            .shadow(color:thumbShadowColor, radius: 4, x:0, y:0)
            
    }

}

//#Preview {
//    let rangeValue: ClosedRange<Double> = 0...200
//    @State var value: Double = 20
//    DavSlider(rangeValue: rangeValue, slideValue: $value, trackHeight: 8)
//}

//Example use of DavSlider
struct ExampleDavSlider: View {

    let rangeValue: ClosedRange<Double> = 0...200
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
