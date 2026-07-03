//
//  PokemonRemoteDataSource.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation

protocol PokemonRemoteDataSource {
    func getPokemon(limit: Int, offset: Int) async throws -> PokemonPaginationDto
    func getPokemonDetail(id: Int) async throws -> PokemonDetailDto
}

class PokemonRemoteDataSourceImpl: PokemonRemoteDataSource {
    func getPokemonDetail(id: Int) async throws -> PokemonDetailDto {
        return try await apiManager.execute(
            .path("/pokemon/\(id)"),
        )
    }
    
    private let apiManager = APIManager.shared
    
    func getPokemon(limit: Int, offset: Int) async throws -> PokemonPaginationDto {
        return try await apiManager.execute(
            .path("/pokemon"),
            queries: [
                "limit": String(limit),
                "offset": String(offset)
            ]
        )
    }
}
