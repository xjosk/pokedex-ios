//
//  PokemonCardView.swift
//  pokedex
//
//  Created by Andrei Carvajal on 03/07/26.
//

import SwiftUI

struct PokemonCardView: View {
    let pokemon: Pokemon
    
    var body: some View {
        NavigationLink(value: pokemon) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(uiColor: .systemBackground))
                .overlay {
                    VStack(spacing: 12) {
                        Group {
                            switch pokemon.imageSource {
                            case .remote(let url):
                                AsyncImage(url: url) { image in
                                    image
                                        .resizable()
                                        .scaledToFit()
                                } placeholder: {
                                    ProgressView()
                                }

                            case .local(let url):
                                if let image = loadImage(from: url) {
                                    image
                                        .resizable()
                                        .scaledToFit()
                                }
                            }
                        }
                        .frame(height: 90)

                        Text(pokemon.name.capitalized)
                            .font(.headline)
                            .foregroundStyle(.primary)
                            .multilineTextAlignment(.center)
                            .lineLimit(1)
                    }
                    .padding()
                }
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.gray.opacity(0.15), lineWidth: 1)
                )
                .shadow(
                    color: .black.opacity(0.08),
                    radius: 8,
                    x: 0,
                    y: 4
                )
        }
    }
}

#Preview {
    PokemonCardView(pokemon: Pokemon(id: 1, name: "", imageSource: .remote(URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png")!)))
}
