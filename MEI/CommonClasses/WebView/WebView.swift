//
//  WebView.swift
//  MEI
//
//  Created by Visions  IOS on 09/10/24.
//

import SwiftUI
import WebKit

//struct WebView: UIViewRepresentable{
//    
//    var url:String
//    
//    func makeUIView(context: Context) -> some UIView {
//        guard let url = URL(string: url) else {
//            return WKWebView()
//        }
//        let webview = WKWebView()
//        webview.load(URLRequest(url: url))
//        return webview
//    }
//    
//    func updateUIView(_ uiView: UIViewType, context: Context) {
//        print("update content")
//    }
//    
//    
//    
//    
//}

struct WebView: UIViewRepresentable {
    var url: String
    var onPageFinished: (() -> Void)?
    var onPageFailed: ((Error) -> Void)?
    var onBackButtonPressed: (() -> Void)?

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        if let validURL = URL(string: url) {
            webView.load(URLRequest(url: validURL))
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        print("update content")
    }

    class Coordinator: NSObject, WKNavigationDelegate {
        var parent: WebView

        init(_ parent: WebView) {
            self.parent = parent
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            parent.onPageFinished?()
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            parent.onPageFailed?(error)
        }
        
        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
                   if webView.canGoBack {
                       parent.onBackButtonPressed?()
                   }
               }
    }
}




import UIKit
import WebKit

class WebViewDelegate: NSObject, WKNavigationDelegate {
    var didFinishLoading: (() -> Void)?
    var didFailLoading: ((Error) -> Void)?
    var onBackButtonPressed: (() -> Void)?

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        didFinishLoading?()
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        didFailLoading?(error)
    }
    
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        // Check if the web view can go back
        if webView.canGoBack {
            onBackButtonPressed?()
        }
    }
}


import SwiftUI
import WebKit

struct WebViewe: UIViewRepresentable {
    let url: URL
    @Binding var isNavigatedBack: Bool // This will be used to detect the back navigation
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(isNavigatedBack: $isNavigatedBack)
    }
    
    class Coordinator: NSObject, WKNavigationDelegate {
        @Binding var isNavigatedBack: Bool

        init(isNavigatedBack: Binding<Bool>) {
            _isNavigatedBack = isNavigatedBack
        }
        
        // Corrected method name
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            // This method is called when the web page finishes loading
            print("Web page loaded successfully.")
        }
        
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            print("Failed to load page: \(error.localizedDescription)")
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            print("Web view started loading...")
        }

        func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
            print("Web view started committed navigation.")
            // Check if the web view is navigating back
            if WebViewCallbackKey.stripeReturn == (webView.url?.absoluteString.suffix(WebViewCallbackKey.stripeReturn.count) ?? "") {
                self.isNavigatedBack = true
            }
        }
        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: any Error) {
            print("Web view started committed didFailProvisionalNavigation.")
        }
        
        
    }
}
