//
//  NavigationManager.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import Foundation
import SwiftUI

class NavigationManager: ObservableObject {
    
    @Published var path: [DestinationEnum] = []
    
    @Published var selectedProducto: Producto? = nil
    
    func navigate(to destination: DestinationEnum) {
        DispatchQueue.main.async {
            self.path.append(destination)
        }
    }
    
    func goBack(levels: Int = 1) {
        DispatchQueue.main.async {
            let countToRemove = min(levels, self.path.count)
            self.path.removeLast(countToRemove)
        }
    }
    
    @ViewBuilder
    func destination(for destination: DestinationEnum) -> some View {
        switch destination {
        case .productosList:
            ListProductView()
                .environmentObject(self)
            
        }
    }
}
