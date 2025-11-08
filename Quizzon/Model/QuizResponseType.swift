//
//  QuizResponseType.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 08/11/25.
//

import Foundation

enum QuizResponseType: String, Codable {
    case navigate
    case answerSelected
    case quizCompleted
}
