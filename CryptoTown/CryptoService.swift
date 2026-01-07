//
//  CryptoService.swift
//  CryptoTown
//
//  Created by Juan.A.Roldan on 13/10/2025.
//


import Foundation

class CryptoService {
    // Función asíncrona para obtener las monedas
    func fetchCoins() async throws -> [CryptoCoin] {
        // 1. URL de la API
        guard let url = URL(string: "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=100&page=1&sparkline=false") else {
            throw URLError(.badURL)
        }
        
        // 2. Hacemos la llamada a la red
        let (data, _) = try await URLSession.shared.data(from: url)
        
        // 3. Decodificamos el JSON a nuestro modelo de Swift
        // Usamos un JSONDecoder para esto
        let decoder = JSONDecoder()
        let coins = try decoder.decode([CryptoCoin].self, from: data)
        
        return coins
    }
    
    func fetchMarketChart(coinId: String, days: String) async throws -> MarketChartData {
        
        // CAMBIA LA URL para que use el parámetro "days"
        let urlString = "https://api.coingecko.com/api/v3/coins/\(coinId)/market_chart?vs_currency=usd&days=\(days)"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        // ... el resto de la función (data, decoder, etc.) no cambia ...
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        let chartData = try decoder.decode(MarketChartData.self, from: data)
        
        return chartData
    }
}
