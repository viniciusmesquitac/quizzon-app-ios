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

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $navigator.path) {
                QuizListView()
                    .applyRoute()
            }
        }
        .environmentObject(navigator)
    }
}
