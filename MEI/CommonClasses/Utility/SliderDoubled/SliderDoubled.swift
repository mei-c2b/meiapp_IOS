//
//  SliderDoubled.swift
//  MEI
//
//  Created by Visions  IOS on 29/07/24.
//

import SwiftUI

struct SliderDoubled : View {
    @State var minValue: CGFloat
    @State var maxValue: CGFloat
    @Binding var minRangeValue: CGFloat
    @Binding var maxRangeValue: CGFloat
    @State var leftHandleViewState = CGSize.zero
    @State var rightHandleViewState = CGSize.zero
    
    @State var trackColor: Color = MeiColor.pink
    @State var trackRangeColor: Color = MeiColor.red
    @State var minThumbImage: ImageResource? = nil
    @State var minThumbFillColor: Color = MeiColor.red
    @State var maxThumbImage: ImageResource? = nil
    @State var maxThumbFillColor: Color = MeiColor.red
    @State var minThumbSize: CGSize = CGSize(width: 24, height: 24)
    @State var maxThumbSize: CGSize = CGSize(width: 24, height: 24)
    @State var trackSize: CGSize = CGSize(width: 100, height: 4)
    @State var trackHeight: CGFloat
    @State var roundCap: Bool = true
    
    var onMinRangeValueChanged: ((CGFloat) -> Void)?
    var onMaxRangeValueChanged: ((CGFloat) -> Void)?
    
    var body: some View {
        let leftHandleDragGesture = DragGesture(minimumDistance: 0.01, coordinateSpace: .local)
            .onChanged { value in
                guard value.location.x >= 0 else {
                    return
                }
             
                if value.location.x <= (self.rightHandleViewState.width + trackSize.width){
                    if value.location.x <= trackSize.width {
                        self.leftHandleViewState.width = value.location.x
                        print("Min range value:",minRange())
                    }
                }
        }
        let rightHandleDragGesture = DragGesture(minimumDistance: 0.01, coordinateSpace: .local)
            .onChanged { value in
                guard value.location.x <= 0 else {
                    return
                }
                if value.location.x <=  (self.leftHandleViewState.width) {
                    if -trackSize.width <= value.location.x {
                        if -(trackSize.width - self.leftHandleViewState.width) <= value.location.x {
                            self.rightHandleViewState.width = value.location.x
                            print("value.location.x: \(value.location.x)")
                            print("Max range value:",maxRange())
                        }
                    }
                }
        }
        return 
        GeometryReader { geometry in
            HStack(spacing: 0) {
                Circle()
                    .fill(minThumbFillColor)
                    .frame(width: minThumbSize.width, height: minThumbSize.height, alignment: .center)
                    .offset(x: leftHandleViewState.width, y: 0)
                    .gesture(leftHandleDragGesture)
                    .zIndex(3)
                    .overlay {
                        if let img = minThumbImage {
                            Image(img)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: minThumbSize.width, height: minThumbSize.height)
                                .offset(x: leftHandleViewState.width, y: 0)
                                .allowsHitTesting(false)
                        }
                    }
                
                Rectangle()
                    .fill(trackRangeColor)
                    .frame(width: CGFloat(leftHandleViewState.width), height: CGFloat(trackSize.height), alignment: .center)
                    .zIndex(1)
                Rectangle()
                    .fill(trackRangeColor)
                    .frame(width: CGFloat(abs(rightHandleViewState.width)), height: CGFloat(trackSize.height), alignment: .center)
                    .offset(x: (trackSize.width - abs(rightHandleViewState.width) - leftHandleViewState.width), y: 0)
                    .zIndex(1)
                Rectangle()
                    .fill(trackColor)
                    .frame(width: CGFloat((trackSize.width - (leftHandleViewState.width + abs(rightHandleViewState.width)))), height: CGFloat(trackSize.height), alignment: .center)
                    .offset(x: rightHandleViewState.width, y: 0)
                    .zIndex(0)
                
                
                Circle()
                    .fill(maxThumbFillColor)
                    .frame(width: maxThumbSize.width, height: maxThumbSize.height, alignment: .center)
                    .offset(x: rightHandleViewState.width, y: 0)
                    .gesture(rightHandleDragGesture)
                    .zIndex(3)
                    .overlay {
                        if let img = maxThumbImage {
                            Image(img)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: maxThumbSize.width, height: maxThumbSize.height)
                                .offset(x: rightHandleViewState.width, y: 0)
                                .allowsHitTesting(false)
                        }
                    }
            }
            .onAppear {
                trackSize.width = geometry.size.width - 40
                trackSize.height = trackHeight
            }
        }
       
    }
    
    private func minRange() -> CGFloat {
        let trackWidth = trackSize.width
        let minThumbPositionWidth = leftHandleViewState.width
        
        let percentageMinThumbPosition = (100 * minThumbPositionWidth)/trackWidth
        let actualRange = maxValue - minValue
        let minRange = (percentageMinThumbPosition * actualRange)/100
        self.onMinRangeValueChanged?(minRange)
        self.minRangeValue = minRange
        return minRange
    }
    
    private func maxRange() -> CGFloat {
        let trackWidth = trackSize.width
        let maxThumbPositionWidth = trackWidth - abs(rightHandleViewState.width)
        
        let percentageMaxThumbPosition = (100 * maxThumbPositionWidth)/trackWidth
        let actualRange = maxValue - minValue
        let maxRange = (percentageMaxThumbPosition * actualRange)/100
        self.onMaxRangeValueChanged?(maxRange)
        self.maxRangeValue = maxRange
        return maxRange
    }
}
