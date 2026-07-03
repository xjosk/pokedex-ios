//
//  FilledButton.swift
//  pokedex
//
//  Created by Andrei Carvajal on 01/07/26.
//

import SwiftUI

struct FilledButton: View {
    let title: String
    var isEnabled = true
    var isBusy = false
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Group {
                if isBusy {
                    ProgressView()
                } else {
                    Text(title)
                }
            }
                .font(.headline)
                .tint(.white)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(isEnabled && !isBusy ? Color.appRed : Color.gray.opacity(0.6))
                .clipShape(Capsule())
        }
        .disabled(!isEnabled || isBusy)
    }
}

#Preview {
    Group {
        FilledButton(title: "Hello!", isEnabled: true) {
            
        }
        FilledButton(title: "Bye!", isEnabled: false) {
            
        }
    }
}
