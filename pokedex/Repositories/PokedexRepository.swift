//
//  PokedexRepository.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import Foundation

enum PokedexError: String, Error {
    case noRecordsFound = "No hay Pokémon para obtener."
}

protocol PokedexRepository {
    func getInitialPokemon(limit: Int) async throws -> PokemonPagination
    func getNextPokemon(limit: Int) async throws -> PokemonPagination?
    func getPokemonDetail(id: Int) async throws -> PokemonDetail
}

final class PokedexRepositoryImpl: PokedexRepository {
    private let internetConnectionChecker = InternetConnectionChecker.shared
    private let localDataSource: PokemonLocalDataSource
    private let remoteDataSource: PokemonRemoteDataSource
    private let localCache: LocalCache

    init(
        localDataSource: PokemonLocalDataSource = PokemonLocalDataSourceImpl(),
        remoteDataSource: PokemonRemoteDataSource = PokemonRemoteDataSourceImpl(),
        localCache: LocalCache = LocalCacheImpl()
    ) {
        self.localDataSource = localDataSource
        self.remoteDataSource = remoteDataSource
        self.localCache = localCache
    }

    private func getLocalResults() throws -> [Pokemon] {
        try localDataSource.getPokemon().compactMap { dto in
            guard
                let name = dto.name,
                let image = dto.image
            else {
                return nil
            }

            return Pokemon(
                id: Int(dto.id),
                name: name,
                imageSource: .local(localCache.getImageLocally(path: image))
            )
        }
    }

    private func fetchRemotePokemon(
        limit: Int,
        localPokemon: [Pokemon]
    ) async throws -> PokemonPagination {
        let result = try await remoteDataSource.getPokemon(limit: limit, offset: localPokemon.count)

        let remotePokemon = result.results.map {
            Pokemon(
                id: $0.id,
                name: $0.name,
                imageSource: .remote(URL(string: $0.image)!)
            )
        }

        savePokemonLocally(pokemon: remotePokemon)
        
        let pokemonPagination = PokemonPagination(
            count: result.count,
            next: result.next,
            previous: result.previous,
            results: localPokemon + remotePokemon
        )
        
        try? localDataSource.savePokemonPagination(pokemonPagination)

        return pokemonPagination
    }

    private func savePokemonLocally(pokemon: [Pokemon]) {
        try? localDataSource.savePokemon(pokemon)

        for pokemon in pokemon {
            guard case let .remote(url) = pokemon.imageSource else {
                continue
            }
            
            Task(priority: .background) {
                guard let path = try await self.localCache.saveImageLocally(url: url) else {
                    return
                }
                
                try? self.localDataSource.saveImageToDto(id: pokemon.id, path: path)
            }
        }
    }

    func getInitialPokemon(limit: Int) async throws -> PokemonPagination {
        let localPokemon = try getLocalResults()
        
        if let pokemonPagination = localDataSource.getPokemonPagination() {
            return PokemonPagination(count: pokemonPagination.count, next: pokemonPagination.next, previous: pokemonPagination.previous, results: localPokemon)
        }

        guard await internetConnectionChecker.hasInternet() else {
            throw PokedexError.noRecordsFound
        }

        return try await fetchRemotePokemon(
            limit: limit,
            localPokemon: localPokemon
        )
    }

    func getNextPokemon(limit: Int) async throws -> PokemonPagination? {
        guard await internetConnectionChecker.hasInternet() else {
            return nil
        }

        let localPokemon = try getLocalResults()

        return try await fetchRemotePokemon(
            limit: limit,
            localPokemon: localPokemon
        )
    }
    
    func getPokemonDetail(id: Int) async throws -> PokemonDetail {
        try await remoteDataSource.getPokemonDetail(id: id).toDomain()
    }
}

extension PokedexRepository {
    func getInitialPokemon(limit: Int = 20) async throws -> PokemonPagination {
        try await getInitialPokemon(limit: limit)
    }

    func getNextPokemon(limit: Int = 20) async throws -> PokemonPagination? {
        try await getNextPokemon(limit: limit)
    }
}
