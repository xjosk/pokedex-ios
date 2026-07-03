//
//  AppTextFieldModifier.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//


import SwiftUI

struct AppTextFieldModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.vertical)
            .overlay(
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.gray),
                alignment: .bottom
            )
            .frame(height: 40)
    }
}

extension View {
    func appTextFieldStyle() -> some View {
        modifier(AppTextFieldModifier())
    }
}
