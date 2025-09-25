//
//  ProductsModel.swift
//  ElektraPruebaTecnica
//
//  Created by Fernando Flores on 25/09/25.
//

import Foundation

// MARK: - Welcome
struct ProductsModel: Codable {
    let mensaje, advertencia: String?
    let resultado: Resultado?
}

// MARK: - Resultado
struct Resultado: Codable {
    let productos: [Producto]?
}

// MARK: - Producto
struct Producto: Codable, Identifiable {
    let id: String?
    let idLinea: Int?
    let codigoCategoria: CodigoCategoria?
    let idModalidad, relevancia: Int?
    let lineaCredito: String?
    let pagoSemanalPrincipal, plazoPrincipal: Int?
    let disponibleCredito: Bool?
    let abonosSemanales: [AbonosSemanale]?
    let sku, nombre: String?
    let urlImagenes: [String]?
    let precioRegular: Int?
    let precioFinal, porcentajeDescuento: Double?
    let descuento: Bool?
    let precioCredito, montoDescuento: Double?
}

// MARK: - AbonosSemanale
struct AbonosSemanale: Codable {
    let plazo, montoAbono, montoDescuentoAbono, montoUltimoAbono: Int?
    let montoFinalCredito, idPromocion, montoDescuentoElektra, montoDescuentoBanco: Int?
    let precio, montoAbonoDigital: Int?
}

enum CodigoCategoria: String, Codable {
    case c = "C"
    case ma = "MA"
    case tl = "TL"
}
