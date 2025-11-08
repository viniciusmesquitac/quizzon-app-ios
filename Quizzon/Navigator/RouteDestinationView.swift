//
//  RouteDestinationView.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 27/10/25.
//

import SwiftUI
import Foundation

struct RouteDestinationView: View {
    let route: Route
    @EnvironmentObject var navigator: Navigator

    var body: some View {
        switch route {
        case .webView(let request):
            WebViewContainer(request: request)
        case .result(let data):
            let result = try? JSONDecoder().decode(QuizResult.self, from: data)
            QuizResultView(result: result)
        }
    }
}

extension View {
    func applyRoute() -> some View {
        self.navigationDestination(for: Route.self) { route in
            RouteDestinationView(route: route)
        }
    }
}
