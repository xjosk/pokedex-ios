//
//  ImageSource.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import Foundation

enum ImageSource: Hashable {
    case remote(URL)
    case local(URL)
}
