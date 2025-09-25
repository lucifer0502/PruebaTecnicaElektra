//
//  UseCaseProductsProtocol.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import Foundation

protocol UseCaseProductsProtocol{
    func getArrayProducts() async throws -> [Producto]
}
