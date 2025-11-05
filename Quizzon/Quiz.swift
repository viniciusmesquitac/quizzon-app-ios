//
//  Quiz.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 28/10/25.
//

import SwiftUI

struct Quiz: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let url: String
}
