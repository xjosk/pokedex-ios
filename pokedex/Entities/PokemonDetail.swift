//
//  PokemonDetailDto.swift
//  pokedex
//
//  Created by Andrei Carvajal on 03/07/26.
//


import Foundation

struct PokemonDetail: Hashable {
    struct Ability: Hashable {
        let name: String
        let url: String
    }
    
    struct Move: Hashable {
        let name: String
        let url: String
    }
    
    struct BaseStat: Hashable {
        let baseStat: Int
        let effort: Int
        let stat: Stat
        
        struct Stat: Hashable {
            let name: String
            let url: String
        }
    }
    
    struct BaseType: Hashable {
        let slot: Int
        let type: `Type`
        
        struct `Type`: Hashable {
            let name: String
            let url: String
        }
    }
        
    let id: Int
    let abilities: [Ability]
    let baseExperience: Int
    let height: Int
    let moves: [Move]
    let name: String
    let stats: [BaseStat]
    let types: [BaseType]
}
