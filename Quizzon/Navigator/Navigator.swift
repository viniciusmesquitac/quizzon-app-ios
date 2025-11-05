//
//  Navigator.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 27/10/25.
//

import SwiftUI
import Combine

final class Navigator: ObservableObject {
    @Published var path = NavigationPath()
    
    func push(route: Route) {
        path.append(route)
    }

    func dismiss() {
        if !path.isEmpty {
            path.removeLast()
        }
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}
