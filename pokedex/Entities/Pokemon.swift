//
//  Pokemon.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation

struct Pokemon: Identifiable, Hashable {
    let id: Int
    let name: String
    let imageSource: ImageSource
}
