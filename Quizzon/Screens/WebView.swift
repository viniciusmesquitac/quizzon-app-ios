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
    
    @Binding var isLoading: Bool
    @Binding var didFinishQuiz: Bool

    @EnvironmentObject var navigator: Navigator
    @EnvironmentObject var cache: Cache

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.userContentController.add(context.coordinator, name: "quiz")
        
        let disableTextSelectionScript = WKUserScript(source: """
        (function() {
          const style = document.createElement('style');
          style.textContent = `
            * {
              -webkit-user-select: none !important;
              user-select: none !important;
              -webkit-touch-callout: none !important;
            }
          `;
          document.head.appendChild(style);
        })();
        """, injectionTime: .atDocumentEnd, forMainFrameOnly: false)
        configuration.userContentController.addUserScript(disableTextSelectionScript)

        let disableZoomScript = WKUserScript(source:  """
        var meta = document.createElement('meta');
        meta.name = 'viewport';
        meta.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';
        document.getElementsByTagName('head')[0].appendChild(meta);
        """, injectionTime: .atDocumentEnd, forMainFrameOnly: true)
        configuration.userContentController.addUserScript(disableZoomScript)

        let wkWebView = WKWebView(frame: .zero, configuration: configuration)
        wkWebView.isInspectable = true
        wkWebView.navigationDelegate = context.coordinator
        
        wkWebView.load(request)
        return wkWebView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) { }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        var parent: WebView
        
        init(_ parent: WebView) {
            self.parent = parent
        }
        
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            do {
                let data = try JSONSerialization.data(withJSONObject: message.body)
                let response = try JSONDecoder().decode(QuizResponse.self, from: data)
                
                switch response.type {
                case .navigate:
                    guard let route = response.route else { return }
                    navigate(to: route)
                    
                case .answerSelected:
                    guard let questionId = response.questionId else { return }
                    print("🔍 Answer selected with id:", response.questionId ?? "nil")
                    parent.cache.set(response, forKey: questionId)
                case .quizCompleted:
                    parent.didFinishQuiz = true
                }
            } catch {
                print("❌ Erro ao decodificar:", error)
            }
        }

        private func navigate(to route: String) {
            guard let url = parent.request.url,
                  let scheme = url.scheme,
                  let port = url.port,
                  let host = url.host,
                  let baseUrl = URL(string: "\(scheme)://\(host):\(port)")
            else {
                return
            }
            let newUrl = baseUrl.appendingPathComponent(route)
            let request = URLRequest(url: newUrl)
            parent.navigator.push(route: .webView(request: request))
        }
        
        private func sendCachedAnswersToWeb(webView: WKWebView) {
            var answers: [QuizResponse] = []
    
            for key in parent.cache.keys {
                if let response: QuizResponse = parent.cache.get(QuizResponse.self, forKey: key) {
                    answers.append(response)
                }
            }

            if !answers.isEmpty,
               let jsonData = try? JSONEncoder().encode(answers),
               let jsonString = String(data: jsonData, encoding: .utf8) {
                let js = """
                if (window.onNativeMessage) {
                  window.onNativeMessage({ type: 'loadAnswers', payload: \(jsonString) });
                } else {
                  console.warn('[iOS] onNativeMessage não definido ainda');
                }
                """
                webView.evaluateJavaScript(js)
                
                print("📤 Enviando respostas ao WebView:", answers.count)
            } else {
                print("⚠️ Nenhuma resposta encontrada no cache")
            }
        }

        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            withAnimation {
                parent.isLoading = false
            }
            
            if (webView.url!.absoluteString.contains("resultado")) {
                sendCachedAnswersToWeb(webView: webView)
            }

        }
    }
}
