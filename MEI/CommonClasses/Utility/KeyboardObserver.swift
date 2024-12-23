//
//  KeyboardObserver.swift
//  MEI
//
//  Created by Visions  IOS on 19/07/24.
//

import SwiftUI
import Combine

class KeyboardObserver: ObservableObject {
    @Published var isKeyboardVisible = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    init() {
        NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)
            .sink { _ in
                print("Keyboard will show")
                self.isKeyboardVisible = true
            }
            .store(in: &cancellables)
        
        NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)
            .sink { _ in
                print("Keyboard will hide")
                self.isKeyboardVisible = false
            }
            .store(in: &cancellables)
    }
}
