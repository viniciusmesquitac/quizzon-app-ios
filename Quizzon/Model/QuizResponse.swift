//
//  QuizResponse.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 08/11/25.
//

import Foundation

struct QuizResponse: Codable, Hashable {
    var route: String?
    var type: QuizResponseType
    var questionId: String?
    var optionId: String?
}
