//
//  ScreenTracker.swift
//  MEI
//
//  Created by Visions  IOS on 19/02/25.
//

import SwiftUI

class ScreenTracker: ObservableObject {
    @Published var currentScreen: String = ""
}

struct ScreenNameModifier: ViewModifier {
    let screenName: String
    @EnvironmentObject var screenTracker: ScreenTracker

    func body(content: Content) -> some View {
        content
            .onAppear {
                screenTracker.currentScreen = screenName
            }
    }
}

extension View {
    func trackScreenName(_ screenName: String) -> some View {
        self.modifier(ScreenNameModifier(screenName: screenName))
    }
}

// use example
//@main
//struct MyApp: App {
//    @StateObject private var screenTracker = ScreenTracker()
//
//    var body: some Scene {
//        WindowGroup {
//            ContentView()
//                .environmentObject(screenTracker)
//        }
//    }
//}
