//
//  Cache.swift
//  Quizzon
//
//  Created by Vinicius Mesquita Coelho on 08/11/25.
//

import Combine
import SwiftUI
import Foundation
import SwiftUI

final class Cache: ObservableObject {

    private let cache = NSCache<NSString, NSData>()
    @Published private(set) var keys: [String] = []
    
    func set<T: Codable>(_ value: T, forKey key: String) {
        do {
            let data = try JSONEncoder().encode(value)
            cache.setObject(data as NSData, forKey: key as NSString)
            if !keys.contains(key) { keys.append(key) }
        } catch {
            print("❌ Erro ao codificar \(key):", error)
        }
    }
    
    func get<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = cache.object(forKey: key as NSString) else { return nil }
        do {
            return try JSONDecoder().decode(T.self, from: data as Data)
        } catch {
            print("❌ Erro ao decodificar \(key):", error)
            return nil
        }
    }
    
    func remove(forKey key: String) {
        cache.removeObject(forKey: key as NSString)
        keys.removeAll(where: { $0 == key })
    }
    
    func clear() {
        cache.removeAllObjects()
        keys.removeAll()
    }
}
