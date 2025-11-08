//
//  Route.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 27/10/25.
//

import Foundation

enum Route: Hashable {
    case webView(request: URLRequest)
    case result(data: Data)
}
