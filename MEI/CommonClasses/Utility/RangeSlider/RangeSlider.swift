//
//  RangeSliderView.swift
//  MEI
//
//  Created by Visions  IOS on 26/07/24.
//

import SwiftUI

struct RangeSliderView: View {
    /// ` Slider` Binding min & max values
    @State var scaleMinValue: Double
    @State var scaleMaxValue: Double
    var slideMinRange: Double
    var slideMaxRange: Double
    @Binding var minValue: Double
    @Binding var maxValue: Double
    var minimumpercentageVal: Double
    var leftKnobWidth: Double = 28
    var leftKnobHeight: Double = 28
    var rightKnobWidth: Double = 28
    var rightKnobHeight: Double = 28
    var barWidth: Double
    var leftKnobColor = Color.white
    var rightKnobColor = Color.white
    var backgroundTrackColor = Color.DesignSystem.Divider
    var selectedTrackColor = Color.DesignSystem.Active
    /// Slider min & max static and dynamic labels value color
    var sliderMinMaxValuesColor = Color.DesignSystem.Active
    /// Set slider min & max Label values
    var lableWidth: Double = 55
    var lableColor = Color.DesignSystem.FieldBg

//    var minLabel: String {
//        String(format: "%.0f", (CGFloat(scaleMinValue) / barWidth) * 100)
//    }
//    var maxLabel: String {
//        String(format: "%.0f", (CGFloat(scaleMaxValue) / barWidth) * 100)
//    }
//    private let heightformatStyle = Measurement<UnitLength>.FormatStyle(width: .abbreviated, usage: .personHeight)
//    var heightMinValue: Measurement<UnitLength> {
//        Measurement(value: (scaleMinValue / barWidth) * 100, unit: UnitLength.inches)
//    }
//    var heightMaxValue: Measurement<UnitLength> {
//        Measurement(value: (scaleMaxValue / barWidth) * 100, unit: UnitLength.inches)
//    }
    var body: some View {
        VStack {
//            /// `Slider` start & end static values show in view
//            HStack {
//                // start value
//                Text(heightMinValue, format: heightformatStyle)
//                    .monospacedDigit()
//                    .frame(width: lableWidth, height: 40, alignment: .center)
//                    .foregroundColor(sliderMinMaxValuesColor)
//                    .background(lableColor, in: RoundedRectangle(cornerRadius: 8))
//                Spacer()
//                // end value
//                Text(heightMaxValue, format: heightformatStyle)
//                    .monospacedDigit()
//                    .frame(width: lableWidth, height: 40, alignment: .center)
//                    .foregroundColor(sliderMinMaxValuesColor)
//                    .background(lableColor, in: RoundedRectangle(cornerRadius: 8))
//            }
//            .frame(width: (barWidth + (rightKnobWidth * 2)))
//            .padding(.horizontal)

            /// `Slider` track view
            ZStack(alignment: .leading) {
                // background track view
                Capsule()
                    .fill(backgroundTrackColor)
                    .frame(width: (barWidth + (rightKnobWidth * 2)), height: 8)

                // selected track view
                Rectangle()
                    .fill(selectedTrackColor)
                    .frame(width: scaleMaxValue - scaleMinValue, height: 8)
                    .offset(x: scaleMinValue + rightKnobWidth)

                HStack(spacing: 0) {
                    // minimum value glob view
                    Circle()
                        .fill(leftKnobColor)
                        .shadow(color: Color.black.opacity(0.2), radius: 12, x: 0, y: 6)
                        .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 0.5)
                        .frame(width: leftKnobWidth, height: leftKnobHeight)
                        .offset(x: scaleMinValue)
                        .gesture(DragGesture().onChanged({ value in
                            /// drag validation
                            if value.location.x >= 0 && value.location.x <= scaleMaxValue {
                                scaleMinValue = value.location.x
                                print("scaleMinValue :",scaleMinValue)
                                _ = minRange()
                            }
                        })
                        )
                        .overlay {
                            Image(.iconSliderThumb)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: leftKnobWidth, height: leftKnobHeight)
                                .offset(x: scaleMinValue)
                                .allowsHitTesting(false)
                        }

                    // maximum value glob view
                    Circle()
                        .fill(rightKnobColor)
                        .shadow(color: Color.black.opacity(0.2), radius: 12, x: 0, y: 6)
                        .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 0.5)
                        .frame(width: rightKnobWidth, height: rightKnobHeight)
                        .offset(x: scaleMaxValue)
                        .gesture(DragGesture().onChanged({ value in
                            /// drag validation
                            if value.location.x <= barWidth && value.location.x >= scaleMinValue {
                                scaleMaxValue = value.location.x
                                print("scaleMaxValue :",scaleMaxValue)
                                _ = maxRange()
                            }
                        })
                        )
                        .overlay {
                            Image(.iconSliderThumb)
                                .aspectRatio(contentMode: .fit)
                                .frame(width: rightKnobWidth, height: rightKnobHeight)
                                .offset(x: scaleMaxValue)
                                .allowsHitTesting(false)
                        }

                }
            }
        }
    }
    
    private func minRange() -> CGFloat {
            let trackWidth = barWidth
            let minThumbPositionWidth = scaleMinValue
        
            let percentageMinThumbPosition = (100 * minThumbPositionWidth)/trackWidth
            let minRange = (percentageMinThumbPosition*100)/slideMaxRange
//            let actualRange = barWidth - scaleMinValue
//            let minRange = (percentageMinThumbPosition * actualRange)/100
//        let minRange = (scaleMinValue/barWidth)*scaleMaxValue
            self.minValue = minRange
        print("minValue: ",minValue)
            return minRange
        }
        
        private func maxRange() -> CGFloat {
            let trackWidth = barWidth
            let maxThumbPositionWidth = barWidth - abs(scaleMaxValue)
            
            let percentageMaxThumbPosition = (100 * maxThumbPositionWidth)/trackWidth
            let maxRange = slideMaxRange-(percentageMaxThumbPosition/slideMaxRange)
//            let actualRange = barWidth - scaleMaxValue
//            let maxRange = (percentageMaxThumbPosition * actualRange)/100
//            let maxRange = (scaleMaxValue/barWidth)*scaleMaxValue
            self.maxValue = maxRange
            print("maxValue: ",maxValue)
            return maxRange
        }
    
}

enum Constants {
    enum Range {
        static var size = RangeSlider.size
    }
}

class RangeSlider {
    @State static var size = UIScreen.main.bounds.width - 140
}

extension Color {
    enum DesignSystem {
        public static let Active = Color.green
        public static let FieldBg = Color.black
        public static let Divider = Color.gray
    }
}

