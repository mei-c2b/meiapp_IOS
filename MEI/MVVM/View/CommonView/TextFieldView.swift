//
//  TextFieldView.swift
//  MEI
//
//  Created by Visions  IOS on 09/07/24.
//

import SwiftUI

// not in use
struct TextFieldWithButtons: View {
    @Binding var text: String
    var placeholder: String
    var leftButtonTitle: String?
    var rightButtonTitle: String?
    var onLeftButtonTap: (() -> Void)?
    var onRightButtonTap: (() -> Void)?
    
    var body: some View {
        HStack {
            if let leftButtonTitle = leftButtonTitle {
                Button(action: {
                    self.onLeftButtonTap?()
                }) {
                    Text(leftButtonTitle)
                }
                .padding(.horizontal, 10) // Adjust padding as needed
                .background(Color.blue) // Example background color
                .foregroundColor(.white) // Example text color
                .cornerRadius(5) // Example corner radius
            }
            
            TextField(placeholder, text: $text)
                .padding(.horizontal)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            if let rightButtonTitle = rightButtonTitle {
                Button(action: {
                    self.onRightButtonTap?()
                }) {
                    Text(rightButtonTitle)
                }
                .padding(.horizontal, 10) // Adjust padding as needed
                .background(Color.blue) // Example background color
                .foregroundColor(.white) // Example text color
                .cornerRadius(5) // Example corner radius
            }
        }
        .padding()
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray, lineWidth: 2) // Border color and width
        )
        .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
    }
}

struct TextFieldWithIconButtons: View {
    var titleIcon: Image?
    var titleFont: Font?
    var frameTitleIcon: CGSize?
    var title: String
    @Binding var text: String
    var placeholder: String
    var leftButtonIcon: Image?
    var frameLeftButtonIcon: CGSize?
    var rightButtonIcon: Image?
    var frameRightButtonIcon: CGSize?
    var isSecureTextEntry: Bool = false
    var onLeftButtonTap: (() -> Void)?
    var onRightButtonTap: (() -> Void)?
    var onEditingChanged: ((Bool) -> Void)?
    var rightIconColor: Color?
    var focusedField: Bool
//    var equalsField: Field?
    
    
    @State private var titleIconSize: CGSize = CGSize(width: 20.0, height: 20.0)
    @State private var leftIconSize: CGSize = CGSize(width: 20.0, height: 20.0)
    @State private var rightIconSize: CGSize = CGSize(width: 20.0, height: 20.0)
    @State private var isEditing: Bool = false //used for detect onediting secureTextField
    
    var body: some View {
        VStack(spacing: 6.0) {
            HStack {
                if titleIcon !=  nil {
                    titleIcon!
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: titleIconSize.width, height: titleIconSize.height)
                        .onAppear {
                            if let newSize = frameTitleIcon {
                                titleIconSize = newSize
                            }
                        }
                }
                Text(title)
                    .font(titleFont != nil ? titleFont! : MeiFontMontserrat.bold(size: 14.0))
                Spacer()
            }
            HStack(spacing: 14.0) {
                if let leftIcon = leftButtonIcon {
                    Button(action: {
                        self.onLeftButtonTap?()
                    }) {
                        leftIcon
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: leftIconSize.width, height: leftIconSize.height)
                    }
                    .onAppear {
                        if let newSize = frameLeftButtonIcon {
                            leftIconSize = newSize
                        }
                    }
                }
                if (isSecureTextEntry == true) {
                    SecureField(placeholder, text: $text, onCommit: { isEditing = false })
                        .onTapGesture {
                            isEditing = true
                        }
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        .keyboardType(.emailAddress)
                } else {
                    if #available(iOS 17.0, *) {
                        TextField(placeholder, text: $text, onEditingChanged: { (editingChanged) in
                            self.onEditingChanged?(editingChanged)
                        })
                        .focusable(focusedField)
                        .font(MeiFontMontserrat.medium(size: 13.0))
                        //                    .padding(.horizontal)
                        //                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    } else {
                        TextField(placeholder, text: $text, onEditingChanged: { (editingChanged) in
                            self.onEditingChanged?(editingChanged)
                        })
                        .font(MeiFontMontserrat.medium(size: 13.0))
                    }
                }
                if let rightIcon = rightButtonIcon {
                    Button(action: {
                        self.onRightButtonTap?()
                    }) {
                        if let color = rightIconColor {
                            rightIcon
                                .renderingMode(.template)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .foregroundColor(color)
                                .frame(width: rightIconSize.width, height: rightIconSize.height)
                        } else {
                            rightIcon
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: rightIconSize.width, height: rightIconSize.height)
                        }
                    }
                    .onAppear {
                        if let newSize = frameRightButtonIcon {
                            rightIconSize = newSize
                        }
                    }
                }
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
        .padding(0)
    }
    
}


struct TextEditorFieldView: View {
    @Binding var text: String
    var placeholder: String
    @FocusState var isInputActive: Bool
  
    
    @State private var titleIconSize: CGSize = CGSize(width: 20.0, height: 20.0)
    
    var body: some View {
        VStack(spacing: 6.0) {
            ZStack {
                TextEditor(text: $text)
                    .font(MeiFontMontserrat.medium(size: 13.0))
//                    .foregroundStyle(.secondary)
                    .padding(.vertical, 8)
                    .lineLimit(2)
                    .focused($isInputActive)
                    .toolbar {
                        if isInputActive == true {
                            ToolbarItemGroup(placement: .keyboard) {
//                                HStack{
                                    Spacer()
                                    Button("Done") {
                                        print("Done")
                                        isInputActive = false
                                    }
//                                }
//                                .padding()
                            }
                        }
                    }
               
                if text.isEmpty && isInputActive == false { 
                    VStack {
                        HStack {
                            Text(placeholder)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundStyle(.tertiary)
                                .padding(.top, 16)
                                .padding(.horizontal, 5)
                            Spacer()
                        }
                        Spacer()
                    }
                    .allowsHitTesting(false)
                }
               
            }
            .padding(.horizontal, 9.0)
            .frame(minHeight: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                    .padding(.all, 1)
            )
            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
        }
        .padding(0)
    }
    
}

struct TextEditorField: View {
    var titleIcon: Image
    var frameTitleIcon: CGSize?
    var title: String
    @Binding var text: String
    var placeholder: String
    @FocusState var isInputActive: Bool
    @State private var showPlaceholder: Bool = false
  
    
    @State private var titleIconSize: CGSize = CGSize(width: 20.0, height: 20.0)
    
    @State private var oldText: String = ""
    @State var characterLimit: Int = 0
    
    var body: some View {
        VStack(spacing: 6.0) {
            HStack {
                titleIcon
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: titleIconSize.width, height: titleIconSize.height)
                    .onAppear {
                        if let newSize = frameTitleIcon {
                            titleIconSize = newSize
                        }
                    }
                Text(title)
                    .font(MeiFontMontserrat.bold(size: 14.0))
                Spacer()
            }
            ZStack {
          
                TextEditor(text: $text)
                    .font(MeiFontMontserrat.medium(size: 13.0))
                    .foregroundStyle(Color.black)
                    .padding(.vertical, 8)
                    .lineLimit(2)
                    .focused($isInputActive)
                    .toolbar {
                        if isInputActive == true {
                            ToolbarItemGroup(placement: .keyboard) {
//                                HStack{
                                    Spacer()
                                    Button("Done") {
                                        print("Done")
                                        isInputActive = false
                                    }
//                                }
//                                .padding()
                            }
                        }
                    }
                    .onAppear{
                        showPlaceholder = text.isEmpty
                    }
                    .onChange(of: text) { newValue in
                        if characterLimit != 0 {
                            if newValue.count <= characterLimit {
                                oldText = newValue
                            } else {
                                text = oldText
                            }
                        }
                        showPlaceholder = newValue.isEmpty
                    }
                
               
                if showPlaceholder {
                    VStack {
                        HStack {
                            Text(placeholder)
                                .font(MeiFontMontserrat.medium(size: 13.0))
                                .foregroundStyle(.tertiary)
                                .padding(.top, 16)
                                .padding(.horizontal, 5)
                            Spacer()
                        }
                        Spacer()
                    }
                    .allowsHitTesting(false)
                }
            }
            .padding(.horizontal, 9.0)
            .frame(minHeight: 48.0)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(MeiColor.lightGray, lineWidth: 1) // Border color and width
                    .padding(.all, 1)
            )
            .cornerRadius(8) // Match the overlay's corner radius for consistent appearance
        }
        .padding(0)
    }
    
}

//import SwiftUI

//struct ContentView: View {
//    @State private var password: String = ""
//    @State private var showPassword: Bool = false
//    
//    var body: some View {
//        VStack {
//            Text("SecureField Example")
//                .font(.title)
//                .padding()
//            
//            SecureField("Enter your password", text: $password)
//                .padding()
//                .background(Color.gray.opacity(0.2))
//                .cornerRadius(8.0)
//                .frame(maxWidth: .infinity)
//                .padding()
//                .overlay(
//                    RoundedRectangle(cornerRadius: 8)
//                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
//                )
//            
//            Toggle(isOn: $showPassword) {
//                Text("Show Password")
//                    .padding()
//                    .foregroundColor(.blue)
//            }
//            
//            if showPassword {
//                Text("Password: \(password)")
//                    .font(.headline)
//                    .padding()
//            }
//            
//            Spacer()
//        }
//        .padding()
//    }
//}
