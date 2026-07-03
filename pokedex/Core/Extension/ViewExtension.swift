//
//  ViewExtension.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import SwiftUI

extension View {
    func loadImage(from url: URL) -> Image? {
            guard
                let data = try? Data(contentsOf: url),
                let uiImage = UIImage(data: data)
            else {
                return nil
            }

            return Image(uiImage: uiImage)
        }
}
