//
//  RangeSliderView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI

struct RangeSlider: View {
    @Binding var minValue: Double
    @Binding var maxValue: Double
    let minRange: Double
    let maxRange: Double

    private let thumbSize: CGFloat = 30
    
    var body: some View {
        VStack {
            GeometryReader { geometry in
                ZStack {
                    // Background track
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: thumbSize / 2)
                        .padding(.horizontal, thumbSize / 2)
                    
                    // Range fill
                    RoundedRectangle(cornerRadius: 5)
                        .fill(Color.blue)
                        .frame(width: CGFloat(maxValue - minValue) / CGFloat(maxRange - minRange) * geometry.size.width,
                               height: thumbSize / 2)
                        .offset(x: CGFloat(minValue - minRange) / CGFloat(maxRange - minRange) * geometry.size.width)

                    // Min slider
                    Circle()
                        .fill(Color.white)
                        .frame(width: thumbSize, height: thumbSize)
                        .overlay(Circle().stroke(Color.blue, lineWidth: 2))
                        .position(x: CGFloat(minValue - minRange) / CGFloat(maxRange - minRange) * geometry.size.width + thumbSize / 2,
                                  y: geometry.size.height / 2)

                    // Max slider
                    Circle()
                        .fill(Color.white)
                        .frame(width: thumbSize, height: thumbSize)
                        .overlay(Circle().stroke(Color.red, lineWidth: 2))
                        .position(x: CGFloat(maxValue - minRange) / CGFloat(maxRange - minRange) * geometry.size.width + thumbSize / 2,
                                  y: geometry.size.height / 2)
                }
                .gesture(DragGesture(minimumDistance: 0).onChanged { value in
                    let newValue = (value.location.x / geometry.size.width) * (maxRange - minRange) + minRange
                    if abs(value.location.x - CGFloat(minValue - minRange) / CGFloat(maxRange - minRange) * geometry.size.width) < thumbSize {
                        minValue = max(min(minValue, newValue), minRange)
                    } else if abs(value.location.x - CGFloat(maxValue - minRange) / CGFloat(maxRange - minRange) * geometry.size.width) < thumbSize {
                        maxValue = min(max(maxValue, newValue), maxRange)
                    }
                })
            }
            .frame(height: thumbSize)
        }
        .padding()
    }
}
