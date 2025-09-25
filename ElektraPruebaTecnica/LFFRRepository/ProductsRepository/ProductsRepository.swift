//
//  ProductsRepository.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import Foundation

internal final class ProductsRespository: ProductsRepositoryProtocol {
    
    func getProducts() async throws -> ProductsModel{
        
        let apiUrl = URL(string: "http://alb-dev-ekt-875108740.us-east-1.elb.amazonaws.com/apps/moviles/caso-practico/plp")!
        
        return try await ApiManager.shared.request(url: apiUrl, method: .get, responseType: ProductsModel.self)
    }
}

