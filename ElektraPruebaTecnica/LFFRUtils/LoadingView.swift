//
//  LoadingView.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import SwiftUI

struct LoadingView: View {
    
    @State private var rotationAngle: Double = 0.0
    @State private var timer = Timer.publish(every: 0.014, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            Image("elektra")
                .resizable()
                .scaledToFit()
                .frame(width: 70, height: 70)
                .rotationEffect(.degrees(rotationAngle))
                .onReceive(timer) { _ in
                    rotationAngle += 5
                    if rotationAngle == 360 { rotationAngle = 0 }
                }
        }
    }
}
