//
//  DropDownMenu.swift
//  MEI
//
//  Created by Visions  IOS on 15/10/24.
//

import SwiftUI

struct DropDownMenu: View {
    let options: [String]
    var menuWdith: CGFloat  =  64
    var buttonHeight: CGFloat  =  30
    var maxItemDisplayed: Int  =  3
    @Binding var selectedOptionIndex: Int?
    @Binding var showDropdown: Bool
    @State  private  var scrollPosition: Int?
    @State var placeholderText: String?
    @State var selectedIndex: Int = 0
    var body: some  View {
        VStack {
            VStack(spacing: 0) {
                Spacer().onTapGesture {
                    withAnimation {
                        showDropdown = false // Hide the picker after selection
                    }
                }
                VStack(spacing: 1) {
                    HStack {
                        Button(action: {
                            withAnimation {
                                showDropdown = false // Hide the picker after selection
                            }
                        }) {
                            Text(LocalizedText.cancel.localized())
                            //                            .frame(width: 100)
                                .padding(.horizontal)
                                .padding(.vertical,15)
                            //                            .background(Color.green)
                                .foregroundColor(Color.black)
                                .cornerRadius(8)
                        }
                        .tint(Color.red)
                        
                        Spacer()
                        
                        // Button to confirm selection
                        Button(action: {
                            withAnimation {
                                selectedOptionIndex = selectedIndex
                                showDropdown = false // Hide the picker after selection
                            }
                        }) {
                            Text(LocalizedText.done.localized())
                            //                            .frame(width: 100)
                                .padding(.horizontal)
                                .padding(.vertical,15)
                            //                            .background(Color.green)
                                .foregroundColor(Color.black)
                                .cornerRadius(8)
                        }
                        .tint(Color.blue)
                    }
                    .background(RoundedRectangle(cornerRadius: 0).fill(MeiColor.lightPink))
                  
                    // selected item
                    
                    Picker("Select an Option", selection: $selectedIndex) {
                        ForEach(0..<options.count, id: \.self) { index in
                            Text(self.options[index])
                                .tag(index) // Set the tag to the index value
                        }
                    }
                    .pickerStyle(WheelPickerStyle()) // This makes it a wheel picker
                    .frame(width: UIScreen.main.bounds.width, height: 170) // Control the size of the picker
                    .clipped() // To ensure the content doesn't overflow
                    .padding(0)
                    .background(RoundedRectangle(cornerRadius: 0).fill(MeiColor.white))
                }
                .background(RoundedRectangle(cornerRadius: 5).fill(MeiColor.lightGray))
                .clipped()
            }
            .foregroundStyle(MeiColor.midLightGray)
           // .background(RoundedRectangle(cornerRadius: 5).fill(MeiColor.lightPink))
        }
        .ignoresSafeArea()
//        .frame(width: menuWdith, height: buttonHeight, alignment: .top)
//        .zIndex(100)
//        .padding(0)
    }
}

//struct DropDownMenu: View {
//    let options: [String]
//    var menuWdith: CGFloat  =  64
//    var buttonHeight: CGFloat  =  30
//    var maxItemDisplayed: Int  =  3
//    @Binding var selectedOptionIndex: Int?
//    @Binding var showDropdown: Bool
//    @State  private  var scrollPosition: Int?
//    @State var placeholderText: String?
//    
//    @State var tapPosition: CGPoint = CGPointMake(20.0, 171.33333333333331)
//    
//    var body: some  View {
//        VStack(alignment: .center, spacing:0.0) {
//            if options.count == 0 {
////                buttonHeight
//                Spacer().frame(height: tapPosition.y)
//            } else  if options.count == 1 {
//                Spacer().frame(height: tapPosition.y + buttonHeight + 5)
//            } else  if options.count == 2 {
//                Spacer().frame(height: tapPosition.y + (buttonHeight * 2) + 5)
//            } else  if options.count >= 3 {
//                Spacer().frame(height: tapPosition.y + (buttonHeight * 2) + 5)
//            }
//            VStack(alignment: .center) {
//                VStack(alignment: .center, spacing: 0) {
//                    // selected item
//                    Button(action: {
//                        withAnimation {
//                            showDropdown.toggle()
//                        }
//                    }, label: {
//                        HStack(spacing:nil) {
//                            if selectedOptionIndex != nil {
//                                Text(options[selectedOptionIndex!])
//                                    .font(MeiFontMontserrat.medium(size: 13.0))
//                                    .foregroundColor(MeiColor.gray)
//                                    .lineLimit(1)
//                                    .frame(maxWidth: .infinity)
//                            } else {
//                                Text(placeholderText ?? "")
//                                    .font(MeiFontMontserrat.medium(size: 13.0))
//                                    .foregroundColor(MeiColor.gray)
//                                    .lineLimit(1)
//                                    .frame(maxWidth: .infinity)
//                            }
//                            Image(.iconDown)
//                                .renderingMode(.template)
//                                .tint(MeiColor.gray)
//                                .aspectRatio(contentMode: .fit)
//                                .frame(width: 9,height: 4)
//                                .rotationEffect(.degrees((showDropdown ?  -180 : 0)))
//                                .frame(width: 20)
//                        }
//                        
//                        
//                        
//                    })
//                    .padding(.horizontal, 5)
//                    .frame(width: menuWdith, height: buttonHeight, alignment: .leading)
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 2)
//                            .stroke(MeiColor.lightGray, lineWidth: 1)
//                    )
//                    // selection menu
//                    if (showDropdown) {
//                        let scrollViewHeight: CGFloat  = options.count > maxItemDisplayed ? (buttonHeight*CGFloat(maxItemDisplayed)) : (buttonHeight*CGFloat(options.count))
//                        ScrollView {
//                            LazyVStack(spacing: 0) {
//                                ForEach(0..<options.count, id: \.self) { index in
//                                    Button(action: {
//                                        withAnimation {
//                                            selectedOptionIndex = index
//                                            showDropdown.toggle()
//                                        }
//                                    }, label: {
//                                        HStack(spacing: 0) {
//                                            Text(options[index])
//                                                .frame(alignment: .center)
//                                                .frame(maxWidth: .infinity)
//                                            if (index == selectedOptionIndex) {
//                                                Image(systemName: "checkmark.circle.fill")
//                                            } else {
//                                                Image(systemName: "")
//                                                    .frame(width: 20)
//                                            }
//                                        }
//                                    })
//                                    .padding(.horizontal, 5)
//                                    .frame(width: menuWdith, height: buttonHeight, alignment: .leading)
//                                }
//                            }
//                            //                        .scrollTargetLayout()
//                        }
//                        //                    .scrollPosition(id: $scrollPosition)
//                        .scrollDisabled(options.count <=  3)
//                        .frame(height: scrollViewHeight)
//                        .onAppear {
//                            if selectedOptionIndex != nil {
//                                scrollPosition = selectedOptionIndex!
//                            }
//                        }
//                    }
//                }
//                .foregroundStyle(MeiColor.midLightGray)
//                .background(RoundedRectangle(cornerRadius: 5).fill(MeiColor.lightPink))
//            }
//            .position(x: tapPosition.x, y: 0.0)
//            .frame(width: menuWdith, height: buttonHeight, alignment: .top)
////            .zIndex(100)
//            Spacer()
//        }
//    }
//}

//struct DropDownMenuExample: View {
//    // Sample data for the number picker (1 to 10)
//    let numbers = Array(22...60).map { String($0) }
//    // State variable to hold the selected number
//    @State var selectedNumber: String = "1"
//    @State var show = false
//    @State var index: Int?
//    
//    var body: some View {
//        DropDownMenu(options: numbers, selectedOptionIndex: $index, showDropdown: $show)
//    }
//}

//#Preview {
//    DropDownMenuExample()
//}
