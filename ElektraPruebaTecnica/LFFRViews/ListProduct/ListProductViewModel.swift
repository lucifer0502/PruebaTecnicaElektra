//
//  ListProductViewModel.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//


import Foundation

final class ListProductViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var products: [Producto] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""
    @Published var showErrorAlert: Bool = false
    
    // MARK: - Dependencies
    private let getProductsUseCase: UseCaseProductsProtocol
    
    // MARK: - Initializer
    init(getProductsUseCase: UseCaseProductsProtocol = UseCaseProducts()) {
        self.getProductsUseCase = getProductsUseCase
    }
    
    // MARK: - Public Methods
    func fetchProducts() {
        isLoading = true
        Task { @MainActor in
            do {
                let response = try await getProductsUseCase.getArrayProducts()
                products = response
            } catch let error as GenericError{
                errorMessage = "Codigo: \(error.codigo), Mensaje: \(error.mensaje) "
                showErrorAlert = true
            }
            isLoading = false
        }
    }
}
