//
//  PokemonDetailViewModel.swift
//  pokedex
//
//  Created by Andrei Carvajal on 03/07/26.
//

import Foundation

@Observable
class PokemonDetailViewModel {
    let repository: PokedexRepository
    let id: Int
    var pokemonDetailState: AsyncState<PokemonDetail> = .idle
    
    init(id: Int, repository: PokedexRepository = PokedexRepositoryImpl()) {
        self.id = id
        self.repository = repository
    }
    
    func getPokemonDetail() {
        pokemonDetailState = .loading
        
        Task {
            do {
                let pokemonDetail = try await repository.getPokemonDetail(id: id)
                
                pokemonDetailState = .success(pokemonDetail)
            } catch let error as APIManager.APIError {
                if case .noInternet = error {
                    pokemonDetailState = .failure(String("No hay conexión a internet."))
                }
                
                pokemonDetailState = .failure(String(describing: error))
            }
            catch {
                pokemonDetailState = .failure(String(describing: error))
            }
        }
    }
}
