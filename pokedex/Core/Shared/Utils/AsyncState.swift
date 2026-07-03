//
//  AsyncState.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import Foundation

enum AsyncState<T: Hashable> : Hashable {
    case idle
    case loading
    case success(T)
    case failure(String)
    
    var value: T? {
        if case .success(let data) = self {
            return data
        }
        return nil
    }
    
    var failureMessage: String? {
        if case .failure(let string) = self {
            return string
        }
        
        return nil
    }
}
