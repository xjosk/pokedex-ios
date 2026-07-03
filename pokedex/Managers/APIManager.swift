//
//  APIManager.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/06/26.
//

import Foundation

final class APIManager {
    
    static let shared = APIManager()
    
    enum URLType {
        case url(URL?)
        case path(String)
    }
    
    enum HTTPMethod: String {
        case GET
        case POST
        case PUT
        case DELETE
        case PATCH
    }
    
    enum APIError: Error {
        case invalidURL
        case invalidResponse
        case requestFailed(statusCode: Int, message: String)
        case noInternet
        case network(URLError)
    }
    
    private init() {}
    
    private let apiUrl = ProcessInfo.processInfo.environment["API_URL"] ?? ""
    
    private func getUrl(_ type: URLType) -> URL? {
        switch type {
        case .url(let url):
            return url
        case .path(let path):
            return URL(string: "\(apiUrl)\(path)")
        }
    }
    
    private func performRequest(
        _ urlType: URLType,
        method: HTTPMethod = .GET,
        headers: [String: String]? = nil,
        queries: [String: String]? = nil,
        body: (any Encodable)? = nil
    ) async throws -> Data {
        guard var url = getUrl(urlType) else {
            throw APIError.invalidURL
        }

        if let queries {
            url.append(queryItems: queries.map {
                URLQueryItem(name: $0.key, value: $0.value)
            })
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue

        headers?.forEach {
            request.setValue($0.value, forHTTPHeaderField: $0.key)
        }

        if let body {
            request.httpBody = try JSONEncoder().encode(body)
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw APIError.invalidResponse
            }

            guard 200...299 ~= httpResponse.statusCode else {
                var errorMessage = "Unknown Error"

                if let dictionary = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let message = dictionary["message"] as? String {
                    errorMessage = message
                }

                throw APIError.requestFailed(
                    statusCode: httpResponse.statusCode,
                    message: errorMessage
                )
            }

            return data
        } catch let error as URLError {
            switch error.code {
            case .notConnectedToInternet:
                throw APIError.noInternet
            default:
                throw APIError.network(error)
            }
        }
    }
    
    func execute<T: Decodable>(
        _ urlType: URLType,
        method: HTTPMethod = .GET,
        headers: [String: String]? = nil,
        queries: [String: String]? = nil,
        body: (any Encodable)? = nil
    ) async throws -> T {
        let data = try await performRequest(
            urlType,
            method: method,
            headers: headers,
            queries: queries,
            body: body
        )
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        return try decoder.decode(T.self, from: data)
    }

    func execute<Body: Encodable>(
        _ urlType: URLType,
        method: HTTPMethod = .GET,
        headers: [String: String]? = nil,
        queries: [String: String]? = nil,
        body: Body? = nil
    ) async throws {
        _ = try await performRequest(
            urlType,
            method: method,
            headers: headers,
            queries: queries,
            body: body
        )
    }
    
    func execute(
        _ urlType: URLType,
        method: HTTPMethod = .GET,
        headers: [String: String]? = nil,
        queries: [String: String]? = nil,
    ) async throws -> Data {
        let data = try await performRequest(
            urlType,
            method: method,
            headers: headers,
            queries: queries,
        )
        
        return data
    }
}
