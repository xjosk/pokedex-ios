//
//  pokedexApp.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import SwiftUI

@main
struct pokedexApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(AuthenticationViewModel())
        }
    }
}
