//
//  PokemonDetailDto.swift
//  pokedex
//
//  Created by Andrei Carvajal on 03/07/26.
//

import Foundation

struct PokemonDetailDto: Decodable {
    struct AbilityDto: Decodable {
        let name: String
        let url: String
        
        private enum CodingKeys: String, CodingKey {
            case ability
        }
        
        private enum AbilityKeys: String, CodingKey {
            case name
            case url
        }
        
        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let ability = try container.nestedContainer(
                keyedBy: AbilityKeys.self,
                forKey: .ability
            )
            
            name = try ability.decode(String.self, forKey: .name)
            url = try ability.decode(String.self, forKey: .url)
        }
    }
    
    struct MoveDto: Decodable {
        let name: String
        let url: String
        
        private enum CodingKeys: String, CodingKey {
            case move
        }
        
        private enum MoveKeys: String, CodingKey {
            case name
            case url
        }
        
        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let move = try container.nestedContainer(
                keyedBy: MoveKeys.self,
                forKey: .move
            )
            
            name = try move.decode(String.self, forKey: .name)
            url = try move.decode(String.self, forKey: .url)
        }
    }
    
    struct BaseStatDto: Decodable {
        let baseStat: Int
        let effort: Int
        let stat: StatDto
        
        struct StatDto: Decodable {
            let name: String
            let url: String
        }
    }
    
    struct BaseTypeDto: Decodable {
        let slot: Int
        let type: TypeDto
        
        struct TypeDto: Decodable {
            let name: String
            let url: String
        }
    }
        
    let id: Int
    let abilities: [AbilityDto]
    let baseExperience: Int
    let height: Int
    let moves: [MoveDto]
    let name: String
    let stats: [BaseStatDto]
    let types: [BaseTypeDto]
}

extension PokemonDetailDto.AbilityDto {
    func toDomain() -> PokemonDetail.Ability {
        .init(name: name, url: url)
    }
}

extension PokemonDetailDto.MoveDto {
    func toDomain() -> PokemonDetail.Move {
        .init(name: name, url: url)
    }
}

extension PokemonDetailDto.BaseStatDto.StatDto {
    func toDomain() -> PokemonDetail.BaseStat.Stat {
        .init(name: name, url: url)
    }
}

extension PokemonDetailDto.BaseStatDto {
    func toDomain() -> PokemonDetail.BaseStat {
        .init(
            baseStat: baseStat,
            effort: effort,
            stat: stat.toDomain()
        )
    }
}

extension PokemonDetailDto.BaseTypeDto.TypeDto {
    func toDomain() -> PokemonDetail.BaseType.`Type` {
        .init(name: name, url: url)
    }
}

extension PokemonDetailDto.BaseTypeDto {
    func toDomain() -> PokemonDetail.BaseType {
        .init(
            slot: slot,
            type: type.toDomain()
        )
    }
}

extension PokemonDetailDto {
    func toDomain() -> PokemonDetail {
        .init(
            id: id,
            abilities: abilities.map({ $0.toDomain() }),
            baseExperience: baseExperience,
            height: height,
            moves: moves.map({ $0.toDomain() }),
            name: name,
            stats: stats.map({ $0.toDomain() }),
            types: types.map({ $0.toDomain() })
        )
    }
}

