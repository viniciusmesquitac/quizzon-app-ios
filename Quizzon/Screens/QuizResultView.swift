//
//  QuizResultView.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 06/11/25.
//

import SwiftUI

struct QuizResultView: View {
    
    var result: QuizResult?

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
        VStack {
            if let result = result {
                Text(result.score)
                Text(result.total)
            }
        }.background(background)
    }
}
