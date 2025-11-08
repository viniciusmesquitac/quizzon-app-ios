//
//  QuizResponse.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 08/11/25.
//


struct QuizResponse: Codable, Hashable {
    var route: String
    var type: QuizResponseType
    var questionId: String?
    var optionId: String?
}