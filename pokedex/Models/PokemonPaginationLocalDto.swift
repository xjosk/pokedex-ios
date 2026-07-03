//
//  PokemonPaginationLocalDto.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation

struct PokemonPaginationLocalDto: Codable {
    let count: Int
    let previous: String?
    let next: String?
}
