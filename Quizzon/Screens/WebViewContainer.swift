//
//  WebViewContainer.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 28/10/25.
//

import SwiftUI

struct WebViewContainer: View {

    var request: URLRequest

    @State var isLoading: Bool = true
    @State var didFinishQuiz: Bool = false
    
    @EnvironmentObject var navigator: Navigator
    
    var loadingView: some View {
        LinearGradient(
            gradient: Gradient(colors: [
                Color(red: 0x0F/255, green: 0x17/255, blue: 0x2A/255),
                Color(red: 0x02/255, green: 0x06/255, blue: 0x17/255)
            ]),
            startPoint: .top,
            endPoint: .bottom
        ).ignoresSafeArea()
    }

    var body: some View {
        WebView(request: request, isLoading: $isLoading, didFinishQuiz: $didFinishQuiz)
            .ignoresSafeArea()
            .animation(.easeOut, value: isLoading)
            .overlay {
                if isLoading { loadingView }
            }
            .navigationBarBackButtonHidden(didFinishQuiz)
            .toolbar {
                if didFinishQuiz {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Reiniciar") {
                            navigator.popToRoot()
                            navigator.push(route: .webView(request: request))
                        }
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                if didFinishQuiz {
                    Button {
                        navigator.popToRoot()
                    } label: {
                        Text("Finalizar")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(.ultraThinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .strokeBorder(Color.white.opacity(0.2), lineWidth: 1)
                            )
                            .shadow(color: .black.opacity(0.25), radius: 8, y: 2)
                            .padding(.horizontal)
                    }
                }
            }
    }
}
