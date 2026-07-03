//
//  InternetConnectionChecker.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//


import Foundation
import Network

final class InternetConnectionChecker {

    static let shared = InternetConnectionChecker()

    private let monitor = NWPathMonitor()

    private(set) var hasNetwork = false

    private init() {
        monitor.pathUpdateHandler = { [weak self] path in
            self?.hasNetwork = path.status == .satisfied
        }

        monitor.start(queue: .global(qos: .background))
    }

    func hasInternet() async -> Bool {
        guard hasNetwork else {
            return false
        }

        return await withTaskGroup(of: Bool.self) { group in

            let urls = [
                URL(string: "https://1.1.1.1")!,         // Cloudflare
                URL(string: "https://8.8.8.8")!,         // Google
                URL(string: "https://9.9.9.9")!,         // Quad9
            ]

            for url in urls {
                group.addTask {
                    await Self.check(url)
                }
            }

            for await result in group {
                if result {
                    group.cancelAll()
                    return true
                }
            }

            return false
        }
    }

    private static func check(_ url: URL) async -> Bool {

        var request = URLRequest(url: url)
        request.httpMethod = "HEAD"
        request.timeoutInterval = 3

        do {
            let (_, response) = try await URLSession.shared.data(for: request)

            if let http = response as? HTTPURLResponse {
                return (200...499).contains(http.statusCode)
            }

            return false
        } catch {
            return false
        }
    }
}
