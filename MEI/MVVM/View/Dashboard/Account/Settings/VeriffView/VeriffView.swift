//
//  VeriffView.swift
//  MEI
//
//  Created by Visions  IOS on 10/01/25.
//

import SwiftUI
import Veriff

struct VeriffView: View {
    
    //MARK: Property
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel = VerificationService()
   
    //MARK: View
    var body: some View {
      
        ZStack{
            VStack {
                settingsHeader
                Button(action: {
                    if let sessionUrl = viewModel.verification?.url, sessionUrl.isEmpty == false {
                        viewModel.veriff.startAuthentication(sessionUrl: sessionUrl)
                    } else {
//                        let veriff = VeriffSdk.shared
//                        veriff.startAuthentication(sessionUrl: "https://magic.veriff.me/v/eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpYXQiOjE3MzY0OTk1NzAsInNlc3Npb25faWQiOiI2NGZjOTU4Ni0yYTVhLTQ5OWQtYjc2MC1lYjJkZDRhNTY1NmEiLCJpaWQiOiIwMGIyZGJlYi0yMjg2LTRmYTMtYTcyOS1kMzczZDM4MDRjYjQifQ.VjiqvvndhTqsLNUsKvuI4fD7D1LiGJSW64EWeEr0H5k")
                    }
                }) {
                    Text("start veriff")
                }
                .padding(.bottom,100)
                Button("get session url") {
                    viewModel.veriffSession()
                }
                .padding(.bottom,100)
                Spacer()
            }
            .navigationBarHidden(true)
        }
    }
    
    var settingsHeader: some View {
        HStack(spacing:0.0) {
            Button {
                actionBackButton()
            } label: {
                Image(.iconBack)
                    .frame(width: 20,height: 20)
            }
            Spacer()
            Text(LocalizedText.verify_your_identity.localized())
                .font(MeiFontMontserrat.bold(size: 15))
                .foregroundColor(MeiColor.black)
                .padding(.leading, 20)
                .padding(.trailing,40)
            Spacer()
        }
        .padding(.all,20)
    }
 
    //MARK: Action
    //this function called when back button on tapped
    func actionBackButton() {
        //navigate to previous open screen
        debugPrint("setting: action back button")
        self.dismiss()
    }
    
}



#Preview {
    VeriffView()
}
