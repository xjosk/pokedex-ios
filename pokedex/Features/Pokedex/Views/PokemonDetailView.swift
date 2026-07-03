//
//  PokemonDetailView.swift
//  pokedex
//
//  Created by Andrei Carvajal on 03/07/26.
//

import SwiftUI

struct PokemonDetailView: View {
    let pokemon: Pokemon
    let viewModel: PokemonDetailViewModel
    
    init(pokemon: Pokemon) {
        self.pokemon = pokemon
        self.viewModel = PokemonDetailViewModel(id: pokemon.id)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {

                // MARK: Hero

                ZStack {
                    LinearGradient(
                        colors: [
                            .blue.opacity(0.25),
                            .cyan.opacity(0.15)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )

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
                    .frame(height: 220)
                    .padding(.top, 24)
                    .shadow(radius: 10)
                }
                .frame(height: 340)

                // MARK: Content
                
                switch viewModel.pokemonDetailState {
                case .success(let pokemonDetail):
                    VStack(alignment: .leading, spacing: 24) {

                        VStack(spacing: 10) {

                            Text(pokemonDetail.name.capitalized)
                                .font(.largeTitle.bold())

                            HStack {
                                ForEach(pokemonDetail.types, id: \.self) { type in
                                    Text(type.type.name.capitalized)
                                        .font(.caption.weight(.semibold))
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 8)
                                        .background(.blue.opacity(0.15))
                                        .clipShape(Capsule())
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)

                        Divider()

                        // MARK: General

                        Section {

                            HStack {
                                Label("Altura", systemImage: "ruler")
                                Spacer()
                                Text("\(pokemonDetail.height)")
                            }

                            HStack {
                                Label("Experiencia Base", systemImage: "bolt.fill")
                                Spacer()
                                Text("\(pokemonDetail.baseExperience)")
                            }

                        } header: {
                            Text("General")
                                .font(.title2.bold())
                        }

                        Divider()

                        // MARK: Stats

                        Section {

                            LazyVGrid(
                                columns: [
                                    GridItem(.flexible()),
                                    GridItem(.flexible())
                                ],
                                spacing: 16
                            ) {

                                ForEach(pokemonDetail.stats, id: \.self) { stat in

                                    VStack(spacing: 8) {

                                        Text(stat.stat.name.capitalized)
                                            .font(.caption)
                                            .multilineTextAlignment(.center)

                                        Text("\(stat.baseStat)")
                                            .font(.title.bold())

                                        Text("EV \(stat.effort)")
                                            .font(.caption2)
                                            .foregroundStyle(.secondary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(.gray.opacity(0.08))
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                            }

                        } header: {
                            Text("Estadísticas Base")
                                .font(.title2.bold())
                        }

                        Divider()

                        // MARK: Abilities

                        Section {

                            ForEach(pokemonDetail.abilities, id: \.self) { ability in

                                Label(
                                    ability.name.capitalized,
                                    systemImage: "sparkles"
                                )
                            }

                        } header: {
                            Text("Habilidades")
                                .font(.title2.bold())
                        }

                        Divider()

                        // MARK: Moves

                        Section {

                            ScrollView(.horizontal, showsIndicators: false) {

                                HStack(spacing: 10) {

                                    ForEach(pokemonDetail.moves, id: \.self) { move in

                                        Text(move.name.capitalized)
                                            .font(.subheadline)
                                            .padding(.horizontal, 14)
                                            .padding(.vertical, 10)
                                            .background(.orange.opacity(0.15))
                                            .clipShape(Capsule())
                                    }
                                }
                            }

                        } header: {
                            Text("Movimientos")
                                .font(.title2.bold())
                        }
                    }
                    .padding(24)
                    .background(.background)
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: 28,
                            style: .continuous
                        )
                    )
                    .offset(y: -28)
                case .failure(let string):
                    Text(string)
                        .frame(height: 350)
                default:
                    ProgressView()
                        .frame(height: 350)
                }
            }
        }
        .ignoresSafeArea()
        .navigationTitle(pokemon.name.capitalized)
        .navigationBarTitleDisplayMode(.inline)
        .animation(.easeInOut, value: viewModel.pokemonDetailState)
        .task {
            viewModel.getPokemonDetail()
        }
    }
}

#Preview {
    PokemonDetailView(
        pokemon: Pokemon(id: 1, name: "pokemon", imageSource: .remote(URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png")!)),
    )
}
