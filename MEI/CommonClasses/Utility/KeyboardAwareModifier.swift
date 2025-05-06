//
//  KeyboardAwareModifier.swift
//  MEI
//
//  Created by Visions  IOS on 19/07/24.
//

import SwiftUI
import Combine

struct KeyboardAwareModifier: ViewModifier {
    @State private var keyboardHeight: CGFloat = 0
    @State private var keyboardAnimationDuration: Double = 0.3
    
    private var notificationCenter = NotificationCenter.default
    private var keyboardWillShow: AnyPublisher<CGFloat, Never> {
        notificationCenter.publisher(for: UIResponder.keyboardWillShowNotification)
            .compactMap { notification in
                (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect)?.height
            }
            .eraseToAnyPublisher()
    }
    private var keyboardWillHide: AnyPublisher<CGFloat, Never> {
        notificationCenter.publisher(for: UIResponder.keyboardWillHideNotification)
            .map { _ in CGFloat(0) }
            .eraseToAnyPublisher()
    }
    
    func body(content: Content) -> some View {
        content
            .padding(.bottom, keyboardHeight)
//            .animation(.easeOut(duration: keyboardAnimationDuration))
            .onReceive(keyboardWillShow.merge(with: keyboardWillHide)) { height in
                withAnimation {
                    keyboardHeight = height
                    if height > 0 {
                        keyboardAnimationDuration = 0.3
                    } else {
                        keyboardAnimationDuration = 0
                    }
                }
            }
    }
}
