//
//  LocalCache.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation

protocol LocalCache {
    func saveImageLocally(url: URL) async throws -> String?
    func getImageLocally(path: String) -> URL
}

class LocalCacheImpl: LocalCache {
    private let apiManager = APIManager.shared
    private let localFileManager = LocalFileManager.shared
    
    func saveImageLocally(url: URL) async throws -> String? {
        let imageData = try await self.apiManager.execute(.url(url))
        
        guard let fileName = url.lastPathComponent.isEmpty
                ? nil
                : url.lastPathComponent
        else {
            return nil
        }
        
        let localURL = try self.localFileManager.save(
            imageData,
            fileName: fileName
        )
        
        return localURL
    }
    
    func getImageLocally(path: String) -> URL {
        localFileManager.url(for: path)
    }
}
