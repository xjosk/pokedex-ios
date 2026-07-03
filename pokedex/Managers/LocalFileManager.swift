//
//  LocalFileManager.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation

final class LocalFileManager {
    static let shared = LocalFileManager()

    private init() {}

    nonisolated private var directory: URL {
        let url = try! FileManager.default.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        )

        let images = url.appendingPathComponent("Images", isDirectory: true)

        if !FileManager.default.fileExists(atPath: images.path) {
            try? FileManager.default.createDirectory(
                at: images,
                withIntermediateDirectories: true
            )
        }

        return images
    }

    nonisolated func save(
        _ data: Data,
        fileName: String = UUID().uuidString,
        fileExtension: String? = nil
    ) throws -> String {

        var url = directory.appendingPathComponent(fileName)

        if let fileExtension {
            url.appendPathExtension(fileExtension)
        }

        try data.write(to: url, options: .atomic)

        return url.lastPathComponent
    }

    func url(for filename: String) -> URL {
        directory.appendingPathComponent(filename)
    }
}
