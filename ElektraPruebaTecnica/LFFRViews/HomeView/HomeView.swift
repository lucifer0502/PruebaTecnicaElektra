//
//  HomeView.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//


import SwiftUI

struct HomeView: View {
    
    @StateObject var navigationManager = NavigationManager()
    
    var body: some View {
        NavigationStack(path: $navigationManager.path) {
            VStack(spacing: 20) {
                
                
                ButtonGeneric(label: "Mostrar Productos", color: .red){
                    navigationManager.navigate(to: .productosList)
                }
                
                
                if let product = navigationManager.selectedProducto {
                    CardGeneric(
                        imageUrls: product.urlImagenes ?? [""] ,
                        title: product.nombre ?? "",
                        subtitle: "\(product.precioFinal ?? 0)",
                        detail: product.codigoCategoria?.rawValue ?? ""
                    )
                    
                    .padding(.horizontal, 10)
                } else {
                    Image(systemName: "cart")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 150, height: 150)
                        .foregroundColor(.gray)
                }
                
                
              
            }
            .navigationDestination(for: DestinationEnum.self) { destination in
                navigationManager.destination(for: destination)
            }
        }
    }
}
