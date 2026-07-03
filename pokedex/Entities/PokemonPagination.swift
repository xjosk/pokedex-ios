//
//  PokemonPagination.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation

struct PokemonPagination: Hashable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [Pokemon]
}
