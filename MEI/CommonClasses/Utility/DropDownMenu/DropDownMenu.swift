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

