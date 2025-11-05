//
//  WebView.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 27/10/25.
//

import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {

    var request: URLRequest

    func makeUIView(context: Context) -> WKWebView {
        let contentController = WKUserContentController()
        contentController.add(context.coordinator, name: "quiz")
        
        let configuration = WKWebViewConfiguration()
        configuration.userContentController = contentController
        
        let wkWebView = WKWebView(frame: .zero, configuration: configuration)
        wkWebView.load(request)

        return wkWebView
    }

    func updateUIView(_ uiView: UIViewType, context: Context) { }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    final class Coordinator: NSObject, WKScriptMessageHandler {

        func userContentController(_ userContentController: WKUserContentController,
                                   didReceive message: WKScriptMessage) {
            
        }
    }

}
