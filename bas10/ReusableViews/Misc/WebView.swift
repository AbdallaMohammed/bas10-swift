import Foundation
@preconcurrency import WebKit
import SwiftUI

struct WebView: UIViewRepresentable {
    let url: URL
    var onRedirect: ((URL) -> Void)?
    
    func makeCoordinator() -> Coordinator {
        Coordinator(onRedirect: onRedirect)
    }
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        uiView.load(request)
    }
    
    class Coordinator: NSObject, WKNavigationDelegate {
        var onRedirect: ((URL) -> Void)?
        
        init(onRedirect: ((URL) -> Void)?) {
            self.onRedirect = onRedirect
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let redirectURL = navigationAction.request.url {
                onRedirect?(redirectURL)
            }
            decisionHandler(.allow)
        }
    }
}
