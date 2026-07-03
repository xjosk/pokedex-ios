//
//  AuthenticationViewModel.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import Foundation

@Observable
class AuthenticationViewModel {
    private let authRepository: any AuthenticationRepository
    
    var loginState: AsyncState<Bool> = .idle
    var authState: AsyncState<User> = .loading
    
    init(authRepository: AuthenticationRepository = AuthenticationRepositoryImpl()) {
        self.authRepository = authRepository
    }
    
    func signIn(email: String, password: String) {
        loginState = .loading
        Task {
            do {
                try await authRepository.logIn(email: email, password: password)

                loginState = .success(true)
            } catch let error as AuthError {
                loginState = .failure(String(describing: error.rawValue))
            } catch {
                loginState = .failure(String(describing: error))
            }
        }
    }
    
    func logOut() {
        authState = .loading
        
        Task {
            try? await authRepository.logOut()
            authState = .idle
        }
    }
    
    func getUserSession() {
        authState = .loading
        Task {
            do {
                let appUser = try await authRepository.getAuthUser()
                
                authState = .success(appUser)
            } catch {
                authState = .failure(String(describing: error))
            }
        }
    }
}
