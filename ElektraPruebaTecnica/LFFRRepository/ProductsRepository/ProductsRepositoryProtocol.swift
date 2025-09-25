//
//  ProductsRepositoryProtocol.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import Foundation

internal protocol ProductsRepositoryProtocol {
    
    //MARK: - Life Cycle
    init()
    
    func getProducts( ) async throws -> ProductsModel
}
