//
//  PokemonDtoPagination.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import Foundation

struct PokemonPaginationDto: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [PokemonDto]
}
