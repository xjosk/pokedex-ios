//
//  PokedexCatalogViewModel.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import Foundation

@Observable
class PokedexCatalogViewModel {
    private let repository: PokedexRepository
    private var offset = 0
    var pokemonPaginationState: AsyncState<PokemonPagination> = .loading
    private var loadMoreTask: Task<Void, Never>?
    
    init(repository: PokedexRepository = PokedexRepositoryImpl()) {
        self.repository = repository
    }
    
    var failedToLoadMore = false
    
    var canLoadMore: Bool {
        pokemonPaginationState.value?.next != nil
    }
    
    func loadMorePokemon() {
        guard canLoadMore else { return }
        guard loadMoreTask == nil else { return }
        
        loadMoreTask = Task {
            defer { loadMoreTask = nil }
            
            do {
                guard
                    let result = try await repository.getNextPokemon()
                else {
                    return
                }
                
                pokemonPaginationState = .success(result)
            } catch {
                failedToLoadMore = true
            }
        }
    }
    
    func getPokemon() {
        pokemonPaginationState = .loading
        
        Task {
            do {
                let result = try await repository.getInitialPokemon()
                pokemonPaginationState = .success(result)
            } catch {
                pokemonPaginationState = .failure(String(describing: error))
            }
        }
    }
}
