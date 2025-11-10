//
//  QuizListView.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 27/10/25.
//

import SwiftUI

struct QuizListView: View {
    
    @EnvironmentObject var navigator: Navigator
    
    let quizzes = [
        Quiz(
            name: "Quiz Exemplo",
            description: "Quiz Exemplo",
            url: "https://quizzon-app-web.vercel.app"
        )
    ]
    
    var background: some View {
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

    var body: some View {
        ZStack {
            List {
                ForEach(quizzes, id: \.id) { quiz in
                    VStack(alignment: .leading) {
                        Text(quiz.name)
                            .font(.headline)
                        Text(quiz.description)
                            .font(.subheadline)
                    }
                    .listRowBackground(Color.clear)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        if let url = URL(string: quiz.url) {
                            let request = URLRequest(url: url)
                            navigator.push(
                                route: .webView(request: request)
                            )
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(background)
        }
        .preferredColorScheme(.dark)
        .navigationTitle("Lets Play!")
    }
}
