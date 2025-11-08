//
//  QuizzonApp.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 27/10/25.
//

import SwiftUI

@main
struct QuizzonApp: App {
    @StateObject private var navigator = Navigator()
    @StateObject private var cache = Cache()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $navigator.path) {
                QuizListView()
                    .applyRoute()
            }
        }
        .environmentObject(cache)
        .environmentObject(navigator)
    }
}
