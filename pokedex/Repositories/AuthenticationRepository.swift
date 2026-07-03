//
//  AuthenticationRepository.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import Foundation

enum AuthError: String, Error {
    case unauthorized = "Credenciales inválidas"
    case unauthenticated = "Sesión no identificada"
}

protocol AuthenticationRepository {
    func getAuthUser() async throws -> User
    func logIn(email: String, password: String) async throws
    func logOut() async throws
}

class AuthenticationRepositoryImpl: AuthenticationRepository {
    private let defaults = UserDefaults.standard
    
    static private let AUTH_TOKEN_KEY = "AUTH_TOKEN"
    
    func getAuthUser() async throws -> User {
        guard let token = defaults.string(forKey: Self.AUTH_TOKEN_KEY) else {
            throw AuthError.unauthenticated
        }
        
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        return User(
            id: "12345",
            email: "test@example.com",
            firstName: "Text",
            lastName: "Example"
        )
    }
    
    func logIn(email: String, password: String) async throws {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        guard email == "test@example.com" && password == "1234" else {
            throw AuthError.unauthorized
        }
        
        defaults.set("dch32923823fj2309hassdhf723", forKey: Self.AUTH_TOKEN_KEY)
    }
    
    func logOut() async throws {
        guard let token = defaults.string(forKey: Self.AUTH_TOKEN_KEY) else {
            return
        }
        
        defaults.removeObject(forKey: Self.AUTH_TOKEN_KEY)
        
        try await Task.sleep(nanoseconds: 500_000_000)
    }
}
