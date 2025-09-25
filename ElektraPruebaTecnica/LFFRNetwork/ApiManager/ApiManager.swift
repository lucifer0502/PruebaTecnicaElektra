//
//  ApiManager.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import SwiftUI

import Foundation

enum HttpMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

final class ApiManager {
    
    static let shared = ApiManager()
    private init() {}
    
    func request<T: Codable>(
        url: URL,
        method: HttpMethod,
        headers: [String: String] = [:],
        requestBody: Encodable? = nil,
        responseType: T.Type
    ) async throws -> T {
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method.rawValue
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")

        
        headers.forEach { key, value in
            urlRequest.setValue(value, forHTTPHeaderField: key)
        }
        
        
        if let requestBody = requestBody {
            urlRequest.httpBody = try JSONEncoder().encode(requestBody)
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(for: urlRequest)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw GenericError(codigo: "Error-401", mensaje: "Respuesta inválida del servidor")
              
            }
            
            guard 200..<300 ~= httpResponse.statusCode else {
                throw GenericError(codigo: "\(httpResponse.statusCode)", mensaje: "Eroor 400 - 500")
            }
            
            do {
                return try JSONDecoder().decode(T.self, from: data)
            } catch {
                throw GenericError(codigo: "Error-403", mensaje: "Error al decodificar el JSON")
            }
            
        } catch {
            throw GenericError(codigo: "unknown", mensaje: error.localizedDescription)
        }
    }
}
