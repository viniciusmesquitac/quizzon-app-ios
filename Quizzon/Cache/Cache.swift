import Foundation
import SwiftUI

@MainActor
final class Cache: ObservableObject {
    
    static let shared = Cache() // Instância global opcional
    
    @Published private(set) var memoryCache: [String: Any] = [:]
    
    private let directoryURL: URL
    
    init() {
        // Cria pasta de cache se não existir
        let fileManager = FileManager.default
        let cacheDir = fileManager.urls(for: .cachesDirectory, in: .userDomainMask).first!
        directoryURL = cacheDir.appendingPathComponent("AppCache", isDirectory: true)
        
        if !fileManager.fileExists(atPath: directoryURL.path) {
            try? fileManager.createDirectory(at: directoryURL, withIntermediateDirectories: true)
        }
    }
    
    // MARK: - Save
    func set<T: Codable>(_ value: T, forKey key: String) {
        memoryCache[key] = value
        
        let fileURL = directoryURL.appendingPathComponent("\(key).json")
        do {
            let data = try JSONEncoder().encode(value)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("❌ Erro ao salvar no cache:", error)
        }
    }
    
    // MARK: - Load
    func get<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        // Primeiro tenta o cache em memória
        if let cached = memoryCache[key] as? T {
            return cached
        }
        
        // Caso contrário, tenta carregar do disco
        let fileURL = directoryURL.appendingPathComponent("\(key).json")
        guard let data = try? Data(contentsOf: fileURL) else { return nil }
        
        do {
            let decoded = try JSONDecoder().decode(T.self, from: data)
            memoryCache[key] = decoded
            return decoded
        } catch {
            print("❌ Erro ao decodificar cache:", error)
            return nil
        }
    }
    
    // MARK: - Remove
    func remove(forKey key: String) {
        memoryCache.removeValue(forKey: key)
        let fileURL = directoryURL.appendingPathComponent("\(key).json")
        try? FileManager.default.removeItem(at: fileURL)
    }
    
    // MARK: - Limpar tudo
    func clearAll() {
        memoryCache.removeAll()
        try? FileManager.default.removeItem(at: directoryURL)
        try? FileManager.default.createDirectory(at: directoryURL, withIntermediateDirectories: true)
    }
}
