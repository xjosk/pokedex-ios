//
//  PokedexCatalogView.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import SwiftUI

struct PokedexCatalogView: View {
    @Environment(AuthenticationViewModel.self) var authViewModel
    @State var viewModel = PokedexCatalogViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                switch (viewModel.pokemonPaginationState) {
                case .success(let data):
                    PokemonGridView(pokemon: data.results, viewModel: viewModel)
                case .loading:
                    LoadingGridView(count: 8)
                        .padding()
                default:
                    Text("¡No pudimos cargar tus Pokémon!")
                }
            }
            .animation(.easeInOut, value: viewModel.pokemonPaginationState)
            .navigationTitle("Pokémon")
            .navigationDestination(for: Pokemon.self) { pokemon in
                PokemonDetailView(pokemon: pokemon)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button("Cerrar Sesión", role: .destructive) {
                            authViewModel.logOut()
                        }
                    } label: {
                        Image(systemName: "gearshape")
                    }
                }
            }
        }
        .task {
            viewModel.getPokemon()
        }
    }
}

#Preview {
    PokedexCatalogView()
        .environment(AuthenticationViewModel())
}
