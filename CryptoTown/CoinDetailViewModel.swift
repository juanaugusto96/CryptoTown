//
//  CoinDetailViewModel.swift
//  CryptoTown
//
//  Created by Juan.A.Roldan on 06/11/2025.
//

import Foundation

@MainActor
class CoinDetailViewModel: ObservableObject {
    
    @Published var chartDataPoints: [PriceDataPoint] = []
    @Published var isLoadingChart = false // Inicia en 'false'
    
    private let coinId: String
    private let cryptoService = CryptoService()
    
    init(coinId: String) {
        self.coinId = coinId
    }
    
    // REEMPLAZA tu antigua función 'loadChartData' con esta:
    func loadChartData(timeRange: TimeRange) async {
        
        // 1. Limpia los datos antiguos y activa el 'loading'
        self.chartDataPoints = []
        self.isLoadingChart = true
        
        do {
            // 2. Llama al servicio con el 'rawValue' del enum (ej: "1", "7", "365")
            let marketChartData = try await cryptoService.fetchMarketChart(coinId: coinId, days: timeRange.rawValue)
            
            // 3. El resto de la transformación de datos no cambia
            self.chartDataPoints = marketChartData.prices.map { dataPoint in
                let timestamp = dataPoint[0] / 1000.0
                let date = Date(timeIntervalSince1970: timestamp)
                let price = dataPoint[1]
                return PriceDataPoint(date: date, price: price)
            }
            
            self.isLoadingChart = false
            
        } catch {
            print("Error cargando datos del gráfico: \(error)")
            self.isLoadingChart = false
        }
    }
}
