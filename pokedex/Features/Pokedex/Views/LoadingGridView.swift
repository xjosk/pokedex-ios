//
//  LoadingGridView.swift
//  pokedex
//
//  Created by Andrei Carvajal on 02/07/26.
//

import SwiftUI

struct LoadingGridView: View {
    let count: Int
    let gridLayout = [GridItem(.flexible()),GridItem(.flexible())]
    
    var body: some View {
        GeometryReader { proxy in
            LazyVGrid(columns: gridLayout, spacing: 10) {
                ForEach(0..<count, id: \.self) { _ in
                    SkeletonView()
                        .frame(height: max(0, proxy.size.width / 2 - 20))
                }
            }
        }
    }
}

#Preview {
    LoadingGridView(count: 8)
        .padding()
}
