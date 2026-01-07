//
//  CryptoCoin.swift
//  CryptoTown
//
//  Created by Juan.A.Roldan on 13/10/2025.
//



import Foundation

// Modelo para los datos de criptomonedas de CoinGecko
// Conforma a Codable (para decodificar JSON) e Identifiable (para usar en Listas)
struct CryptoCoin: Codable, Identifiable {
    let id: String
    let symbol: String
    let name: String
    let image: String
    let currentPrice: Double
    let priceChange24h: Double? // Usamos opcional por si algún dato no viene

    // Para que Codable funcione con los nombres del JSON (snake_case)
    enum CodingKeys: String, CodingKey {
        case id, symbol, name, image
        case currentPrice = "current_price"
        case priceChange24h = "price_change_24h"
    }
}
// 1. Este struct es para decodificar la respuesta JSON de la API
struct MarketChartData: Codable {
    let prices: [[Double]]
    // La API también devuelve market_caps y total_volumes,
    // pero los ignoramos ya que solo queremos los precios.
}

// 2. Este struct es para formatear los datos para el Gráfico (Charts)
//    Es mucho más fácil de usar que un array de arrays.
struct PriceDataPoint: Identifiable {
    let id = UUID()
    let date: Date
    let price: Double
}
enum TimeRange: String, CaseIterable, Identifiable {
    case day = "1"
    case week = "7"
    case year = "365"
    
    // Identifiable requiere una propiedad 'id'
    var id: String { self.rawValue }
    
    // Un nombre amigable para mostrar en el botón
    var displayName: String {
        switch self {
        case .day:
            return "24h"
        case .week:
            return "7d"
        case .year:
            return "1a"
        }
    }
}
