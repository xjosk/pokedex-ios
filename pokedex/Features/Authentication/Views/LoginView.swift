//
//  LoginView.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import SwiftUI

struct LoginView: View {
    @Environment(AuthenticationViewModel.self) var authViewModel
    @State var email = ""
    @State var password = ""
    @State private var presentAuthFailedAlert: Bool = false
    
    var isEnabled: Bool {
        return !email.isEmpty && !password.isEmpty
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Image(.appLogo)
                .resizable()
                .scaledToFit()
            
            TextField("Correo", text: $email)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .appTextFieldStyle()
                .accessibilityIdentifier("Campo-Correo")
            
            SecureField("Contraseña", text: $password)
                .appTextFieldStyle()
                .accessibilityIdentifier("Campo-Contraseña")
            
            FilledButton(title: "Entrar", isEnabled: isEnabled, isBusy: authViewModel.loginState == .loading) {
                authViewModel.signIn(email: email, password: password)
            }
            .accessibilityIdentifier("Boton-Entrar")
        }
        .onChange(of: authViewModel.loginState) { _, newState in
            switch newState {
            case .failure:
                presentAuthFailedAlert = true

            case .success:
                authViewModel.getUserSession()

            default:
                break
            }
        }
        .padding()
        .alert("Error", isPresented: $presentAuthFailedAlert, presenting: authViewModel.loginState, actions: { _ in
            Button("OK") { presentAuthFailedAlert = false }
        }, message: { loginState in
            Text(loginState.failureMessage ?? "")
        })
    }
}

#Preview {
    LoginView()
        .environment(AuthenticationViewModel())
}
