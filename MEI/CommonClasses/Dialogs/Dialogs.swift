//
//  Dialogs.swift
//  MEI
//
//  Created by Visions  IOS on 04/07/24.
//

import SwiftUI
import UIKit

//struct CustomAlertView<T: Hashable, M: View>: View {
//    
//    // 1.
//    @Binding private var isPresented: Bool
//    // 2.
//    @State private var titleKey: LocalizedStringKey
//    // 3.
//    @State private var actionTextKey: LocalizedStringKey
//  
//    // 4.
//    private var data: T?
//    // 5.
//    private var actionWithValue: ((T) -> ())?
//    // 6.
//    private var messageWithValue: ((T) -> M)?
//  
//    // 7.
//    private var action: (() -> ())?
//    // 8.
//    private var message: (() -> M)?
//  
//    // TODO: init()
//}
//
//extension View {
//    /// func customAlert<M, T: Hashable> content ...
//  
//    func customAlert<M>(
//        _ titleKey: LocalizedStringKey,
//        isPresented: Binding<Bool>,
//        actionText: LocalizedStringKey,
//        action: @escaping () -> (),
//        @ViewBuilder message: @escaping () -> M
//    ) -> some View where M: View {
//        fullScreenCover(isPresented: isPresented) {
//            CustomAlertView(
//                titleKey,
//                isPresented,
//                actionTextKey: actionText,
//                action: action,
//                message: message
//            )
//            .presentationBackground(.clear)
//        }
//        .transaction { transaction in
//            if isPresented.wrappedValue {
//                // disable the default FullScreenCover animation
//                transaction.disablesAnimations = true
//      
//                // add custom animation for presenting and dismissing the FullScreenCover
//                transaction.animation = .linear(duration: 0.1)
//            }
//        }
//    }
//}
