//
//  TextFieldDropDownView.swift
//  MEI
//
//  Created by Visions  IOS on 08/08/24.
//

import SwiftUI

struct TextFieldDropDownView: View {
    
    var titleIcon: Image?
    var frameTitleIcon: CGSize?
    var title: String?
    var userIntrection: Bool = true
    var opacity: Double = 1.0
    @Binding var selectionOption : [String]
    @Binding var selectedOption : String?
    @Binding var tag: Int?
    @State private var showingDropDown: Bool = false
    var placeholderText: String = LocalizedText.__Select__.localized()
    
    var callbackSelectionOptionEmpty: (() -> Void)? = nil
    
    
    @State private var titleIconSize: CGSize = CGSize(width: 20.0, height: 20.0)
    
    var body: some View {
        VStack(spacing: 6.0) {
            if let title = title {
                HStack {
                    if let titleIcon = titleIcon {
                        titleIcon
                            .aspectRatio(contentMode: .fit)
                            .frame(width: titleIconSize.width, height: titleIconSize.height)
                            .onAppear {
                                if let newSize = frameTitleIcon {
                                    titleIconSize = newSize
                                }
                            }
                    }
                    Text(title)
                        .font(MeiFontMontserrat.bold(size: 14.0))
                    Spacer()
                }
            }
            if userIntrection {
                if selectionOption.count == 0 {
                    
                    HStack(spacing: 14.0) {
                        Text("\(selectedOption ?? placeholderText)")
                            .font(MeiFontMontserrat.medium(size: 13.0))
                            .foregroundColor(selectedOption != nil ? Color.black : Color.gray)
                            .lineLimit(1)
      
                        Spacer()
                        Image(.iconDown)
                            .renderingMode(.template)
                            .aspectRatio(contentMode: .fit)
                            .tint(Color.gray)
                            .frame(width: 9, height: 4)
                            .rotationEffect(Angle(degrees: showingDropDown ? 180 : 0))
                    }
                    .padding(.horizontal, 14.0)
                    .frame(height: 48.0)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                            .padding(.all, 1)
                    )
                    .background(MeiColor.white)
                    .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
                    .onTapGesture {
                        callbackSelectionOptionEmpty?()
                    }
                    
                }
                
                else {
                    Menu {
                        ForEach(Array($selectionOption.enumerated()), id: \.offset){ index, $item in
                            Button(item) {
                                self.tag = index
                                self.selectedOption = item
                                self.showingDropDown = false
                            }
                        }
                    } label: {
                        HStack(spacing: 14.0) {
                            Text("\(selectedOption ?? placeholderText)")
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundColor(selectedOption != nil ? Color.black : Color.gray)
                                .lineLimit(1)
                            Spacer()
                            Image(.iconDown)
                                .renderingMode(.template)
                                .aspectRatio(contentMode: .fit)
                                .tint(Color.gray)
                                .frame(width: 9, height: 4)
                                .rotationEffect(Angle(degrees: showingDropDown ? 180 : 0))
                        }
                        .padding(.horizontal, 14.0)
                        .frame(height: 48.0)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                                .padding(.all, 1)
                        )
                        .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
                    }
                    .background(MeiColor.white)
                    .cornerRadius(8)
                    .onTapGesture(perform: {
                        //                self.showingDropDown = true
                    })
                    .onDisappear {
                        print("textField drop down: onDisappear")
                        showingDropDown = false
                    }
                    .opacity(opacity)
                }
            } else {
                HStack(spacing: 14.0) {
                    Text("\(selectedOption ?? placeholderText)")
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .foregroundColor(selectedOption != nil ? Color.black : Color.gray)
                        .lineLimit(1)
                    Spacer()
                    Image(.iconDown)
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
                        .tint(Color.customLightGray)
                        .frame(width: 9, height: 4)
                        .rotationEffect(Angle(degrees: showingDropDown ? 180 : 0))
                }
                .allowsHitTesting(false)
                .padding(.horizontal, 14.0)
                .frame(height: 48.0)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                        .padding(.all, 1)
                )
                .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
                .opacity(opacity)
            }
        }
        .onAppear {
            print("textField drop down: hide keyboard")
            hideKeyboard()
        }
    }
}
