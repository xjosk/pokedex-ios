//
//  PokemonGridView.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import SwiftUI

struct PokemonGridView: View {
    let pokemon: [Pokemon]
    let gridLayout = [GridItem(.flexible()),GridItem(.flexible())]
    let viewModel: PokedexCatalogViewModel
    
    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                LazyVStack {
                    LazyVGrid(columns: gridLayout, spacing: 10) {
                        ForEach(pokemon) { pokemon in
                            PokemonCardView(pokemon: pokemon)
                                .frame(height: proxy.size.width / 2 - 20)
                                .accessibilityIdentifier("Pokemon-\(pokemon.name)")
                        }
                    }
                    if viewModel.canLoadMore {
                        ProgressView()
                            .frame(height: proxy.size.width / 2 - 20)
                            .onAppear {
                                viewModel.loadMorePokemon()
                            }
                            .accessibilityIdentifier("Indicador-Progreso")
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    PokemonGridView(
        pokemon: [],
        viewModel: PokedexCatalogViewModel()
    )
}
