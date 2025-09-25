//
//  UseCaseProducts.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import Foundation

class UseCaseProducts: UseCaseProductsProtocol{
    
    // MARK: - Dependencies
    private let getProductsRepository: ProductsRepositoryProtocol
    
    // MARK: - Initializer
    init(getProductsRepository: ProductsRepositoryProtocol = ProductsRespository()) {
        self.getProductsRepository = getProductsRepository
    }
    
    // MARK: - Use Case Execution
    func getArrayProducts() async throws -> [Producto] {
        
        let response = try await getProductsRepository.getProducts()
        
        guard let arrayProducts = response.resultado?.productos else {
            throw GenericError(codigo: "", mensaje: "Ocurrió un error inesperado, inténtelo más tarde")
        }
        return arrayProducts
    }
}
