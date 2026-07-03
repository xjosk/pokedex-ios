//
//  ContentView.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(AuthenticationViewModel.self) var authViewModel
        
        var body: some View {
            Group {
                switch authViewModel.authState {
                case .loading:
                    ZStack {
                        Color.appRed.ignoresSafeArea()
                        ProgressView()
                            .tint(.white)
                    }
                    
                case .success:
                    PokedexCatalogView()
                    
                case .idle, .failure:
                    LoginView()
                }
            }
            .animation(.easeInOut, value: authViewModel.authState)
            .task {
                authViewModel.getUserSession()
            }
        }
}

#Preview {
    ContentView()
        .environment(AuthenticationViewModel())
        
}
