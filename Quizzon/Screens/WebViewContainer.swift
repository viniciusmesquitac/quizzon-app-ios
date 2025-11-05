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

    var body: some View {
        WebView(request: request, isLoading: $isLoading)
            .ignoresSafeArea()
            .animation(.easeOut, value: isLoading)
            .overlay {
                if isLoading {
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0x0F/255, green: 0x17/255, blue: 0x2A/255),
                            Color(red: 0x02/255, green: 0x06/255, blue: 0x17/255)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .ignoresSafeArea()
                }
            }
    }
}
