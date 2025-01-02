//
//  FAQView.swift
//  MEI
//
//  Created by Visions  IOS on 09/10/24.
//

import SwiftUI

struct OpenLinkView: View {
    @Environment(\.dismiss) var dismiss
//    @StateObject var store = Store()
    var titleString: String = "OpenLink Title"
    @Binding var urlString: String
    
    @State var isNavigatedBack: Bool = false
    var body: some View {
//          NavigationView { // use it if needed
                VStack(spacing: 0){
                        VStack(spacing:0) {
                            HStack(spacing:0) {
                                Button(action: { dismiss() }) {
                                    ZStack {
                                        Image(.iconBack)
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 6,height: 11)
                                    }
                                    .frame(width: 20,height: 20)
                                }
                                .frame(width: 20,height: 20)
                                Text(titleString)
                                    .font(MeiFontMontserrat.bold(size: 16.0))
                                    .foregroundColor(MeiColor.black)
                                    .lineLimit(1)
                                    .frame(maxWidth: .infinity)
                                Spacer().frame(width: 20)
                            }
                            .padding(.horizontal, 20)
                        }
                        .frame(height: 60)
                      WebView(url: urlString,
                                    onPageFinished: {
                                        print("Page finished loading!")
                                    },
                                    onPageFailed: { error in
                                        print("Failed to load page: \(error.localizedDescription)")
                                    },onBackButtonPressed: {
                                         print("Back button pressed!")
                                         // Call your custom function here
                                    })
              }
              .background(.white)
              .navigationBarHidden(true)
              .onAppear{
                  print("url is: ", urlString)
//                  Task {
//                     await store.requestProducts()
//                  }
              }
      }
    
//    private func openLinkUrl() -> String {
//        switch titleString {
//        case LocalizedText.faqs:
//            return Prefs.shared.isFAQ
//        case LocalizedText.terms_and_conditions:
//            return Prefs.shared.isTermsCondition
//        case LocalizedText.privacy_policy:
//            return Prefs.shared.isPrivacyPolicy
//        default:
//            return ""
//        }
//    }

}
//
//#Preview {
//    OpenLinkView()
//}
