//
//  ButtonGeneric.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import SwiftUI

struct ButtonGeneric: View {
    let label: String
    var color: Color? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .foregroundColor(.white)
                .padding(.vertical, 18)
                .padding(.horizontal, 20)
        }
        .background(color ?? .blue)
        .cornerRadius(15)
        .padding()
    }
}

