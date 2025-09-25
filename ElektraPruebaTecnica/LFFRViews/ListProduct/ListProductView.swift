//
//  ListProductView.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import SwiftUI

struct ListProductView: View {
    
    @StateObject var viewModel = ListProductViewModel()
    @EnvironmentObject var navigationManager: NavigationManager
    
    var body: some View {
        NavigationView {
            ZStack{
                
                List(viewModel.products) { product in
                    Button {
                        navigationManager.selectedProducto = product
                        navigationManager.goBack()
                    } label: {
                        CardGeneric(
                            imageUrls: product.urlImagenes ?? [""] ,
                            title: product.nombre ?? "",
                            subtitle: "\(product.precioFinal ?? 0)",
                            detail: product.codigoCategoria?.rawValue ?? ""
                        )
                        .padding(.horizontal, 10)
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                }
                .listStyle(PlainListStyle())

                if viewModel.isLoading {
                    LoadingView()
                }
            }
            .navigationTitle("Productos")
            .task {
                viewModel.fetchProducts()
            }
            .alert(isPresented: $viewModel.showErrorAlert) {
                Alert(
                    title: Text("Alerta"),
                    message: Text(viewModel.errorMessage),
                    dismissButton: .default(Text("Aceptar"))
                )
            }
        }
    }
}

#Preview {
    ListProductView()
}
