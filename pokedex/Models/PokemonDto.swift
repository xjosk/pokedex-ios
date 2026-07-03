//
//  PokemonDto.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import Foundation

struct PokemonDto: Codable {
    let id: Int
    let name: String
    let url: String
    let image: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case url
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        name = try container.decode(String.self, forKey: .name)
        url = try container.decode(String.self, forKey: .url)
        
        guard let id = Int(
            url
                .split(separator: "/")
                .last(where: { !$0.isEmpty }) ?? ""
        ) else {
            throw DecodingError.dataCorruptedError(
                forKey: .url,
                in: container,
                debugDescription: "Couldn't parse Pokemon model"
            )
        }
        
        self.id = id
        self.image = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(id).png"
    }
}
