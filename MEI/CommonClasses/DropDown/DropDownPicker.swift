//
//  DropDownPicker.swift
//  MEI
//
//  Created by Visions  IOS on 05/08/24.
//

import SwiftUI

struct ContentView: View {
    
    @State var selection1: String? = nil
    @State var surl: String = ""
    
    var body: some View {
        VStack {
            Text("test view")
            Text("Open by url is: \(surl)")
        }
        .onOpenURL { url in
            surl = url.absoluteString
        }
//            DropDownPicker(
//                selection: $selection1,
//                options: [
//                    "Apple",
//                    "Google",
//                    "Amazon",
//                    "Facebook",
//                    "Instagram"
//                ]
//            )
    }
}

enum DropDownPickerState {
    case top
    case bottom
}

struct DropDownPicker: View {
    
    @Binding var selection: String?
    var state: DropDownPickerState = .bottom
    var options: [String]
    var maxWidth: CGFloat = 180
    var maxHeight: CGFloat = 50
    var placeholderColor: Color = Color.gray
    var boarderColor: Color = Color.gray
    var iconColor: Color = Color.gray
    
    @State var showDropdown = false
    
    @SceneStorage("drop_down_zindex") private var index = 1000.0
    @State var zindex = 1000.0
    
    var body: some View {
        GeometryReader {
            let size = $0.size
            
            VStack(spacing: 0) {
                
                
                if state == .top && showDropdown {
                    OptionsView()
                }
                
                HStack {
//                    Text(selection == nil ? "Select" : selection!)
                    Text(selection == nil ? LocalizedText.__Select__.localized() : selection!)
                        .foregroundColor(selection != nil ? .black : placeholderColor)
                        .font(MeiFontMontserrat.semiBold(size: 13.0))
                    
                    Spacer(minLength: 0)
                    
//                    Image(systemName: state == .top ? "chevron.up" : "chevron.down")
                    Image(state == .top ? .iconUp : .iconDown)
                        .renderingMode(.template)
                        .aspectRatio(contentMode: .fit)
                        .font(.title3)
                        .foregroundColor(iconColor)
                        .rotationEffect(.degrees((showDropdown ? -180 : 0)))
                }
                .padding(.horizontal, 15)
                .frame(width: maxWidth, height: maxHeight)
                .background(.white)
                .contentShape(.rect)
                .onTapGesture {
                    index += 1
                    zindex = index
                    withAnimation(.snappy) {
                        showDropdown.toggle()
                    }
                }
//                .clipped()
//                .background(.white)
//                .cornerRadius(10)
//                .overlay {
//                    RoundedRectangle(cornerRadius: 10)
//                        .stroke(.gray)
//                }
                .zIndex(10)
                
                if state == .bottom && showDropdown {
                    OptionsView()
//                        .clipped()
//                        .background(.white)
//                        .cornerRadius(10)
//                        .overlay {
//                            RoundedRectangle(cornerRadius: 10)
//                                .stroke(.gray)
//                        }
                }
            }
            .clipped()
            .background(.white)
            .cornerRadius(10)
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(boarderColor)
            }
            .frame(height: size.height, alignment: state == .top ? .bottom : .top)
            
        }
        .frame(width: maxWidth, height: (state == .bottom && showDropdown) ? .infinity : maxHeight )
//        .frame(width: maxWidth, height: maxHeight )
        .zIndex(zindex)
    }
    
    
    func OptionsView() -> some View {
        VStack(spacing: 0) {
            ForEach(options, id: \.self) { option in
                HStack {
                    Text(option)
                        .font(MeiFontMontserrat.medium(size: 13.0))
                    Spacer()
                    Image(systemName: "checkmark")
                        .opacity(selection == option ? 1 : 0)
                }
                .foregroundStyle(selection == option ? Color.primary : placeholderColor)
                .animation(.none, value: selection)
                .frame(height: 40)
                .contentShape(.rect)
                .padding(.horizontal, 15)
                .onTapGesture {
                    withAnimation(.snappy) {
                        selection = option
                        showDropdown.toggle()
                    }
                }
//                Divider()
            }
        }
        .transition(.move(edge: state == .top ? .bottom : .top))
        .zIndex(1)
    }
}

//#Preview {
//    var friuts = ["apple", "banana", "orange", "kiwi"]
//       @State var selectedFruit: String = "banana"
//    DropDownPicker(selection: $selectedFruit, options: friuts)
//}
