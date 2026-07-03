//
//  PokemonLocalDataSource.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation
import CoreData

enum PersistenceError: Error {
    case couldntSave
    case couldntGet
}

protocol PokemonLocalDataSource {
    func savePokemon(_ pokemon: [Pokemon]) throws
    func getPokemon() throws -> [PokemonLocalDto]
    func saveImageToDto(id: Int, path: String) throws
    func savePokemonPagination(_ pagination: PokemonPagination) throws
    func getPokemonPagination() -> PokemonPaginationLocalDto?
}

class PokemonLocalDataSourceImpl: PokemonLocalDataSource {
    private let context = PersistenceController.shared.container.viewContext
    private let defaults = UserDefaults.standard
    static private let POKEMON_PAGINATION_KEY = "POKEMON_PAGINATION_KEY"
    
    func savePokemon(_ pokemon: [Pokemon]) throws {
        for pokemon in pokemon {
            let pokemonLocalDto = PokemonLocalDto(context: context)
            pokemonLocalDto.id = Int64(pokemon.id)
            pokemonLocalDto.name = pokemon.name
            pokemonLocalDto.image = ""
            
            do {
                try context.save()
            } catch {
                throw PersistenceError.couldntSave
            }
        }
    }
    
    func saveImageToDto(id: Int, path: String) throws {
        let request: NSFetchRequest<PokemonLocalDto> = PokemonLocalDto.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", id)
        
        do {
            if let pokemon = try context.fetch(request).first {
                pokemon.image = path
                
                try context.save()
            }
        } catch {
            throw PersistenceError.couldntSave
        }
    }
    
    func getPokemon() throws -> [PokemonLocalDto] {
        let request: NSFetchRequest<PokemonLocalDto> = PokemonLocalDto.fetchRequest()

        do {
            let pokemon = try context.fetch(request)

            return pokemon
        } catch {
            throw PersistenceError.couldntGet
        }
    }
    
    func savePokemonPagination(_ pagination: PokemonPagination) throws {
        let dto = PokemonPaginationLocalDto(
            count: pagination.count,
            previous: pagination.previous,
            next: pagination.next
        )

        do {
            let data = try JSONEncoder().encode(dto)
            defaults.set(data, forKey: Self.POKEMON_PAGINATION_KEY)
        }
    }

    func getPokemonPagination() -> PokemonPaginationLocalDto? {
        guard let data = defaults.data(forKey: Self.POKEMON_PAGINATION_KEY) else {
            return nil
        }

        return try? JSONDecoder().decode(PokemonPaginationLocalDto.self, from: data)
    }
    
}
