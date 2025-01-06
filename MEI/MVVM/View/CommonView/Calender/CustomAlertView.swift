//
//  CustomAlertView.swift
//  MEI
//
//  Created by Visions  IOS on 04/12/24.
//

import SwiftUI

struct CustomAlertView: View {
    var message: String
    var onDismiss: () -> Void
    
    var body: some View {
        HStack {
            Spacer()
            VStack{
                Spacer()
                VStack(spacing: 20) {
                    Text(message)
                        .font(.headline)
                        .padding()
                    HStack {
                        Button(action: onDismiss) {
                            Text(LocalizedText.ok.localized())
                                .foregroundColor(.blue)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                }
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 20)
                .padding(.horizontal, 40)
                .padding(.vertical, 40)
                .transition(.scale)
                Spacer()
            }
            Spacer()
        }
        .background(Color.black.opacity(0.4).edgesIgnoringSafeArea(.all))
    }
}


//#Preview {
//    CustomAlertView()
//}
