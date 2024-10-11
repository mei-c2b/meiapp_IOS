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
