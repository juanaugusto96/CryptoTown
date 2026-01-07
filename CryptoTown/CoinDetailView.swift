//
//  CoinDetailView.swift
//  CryptoTown
//
//  Created by Juan.A.Roldan on 06/11/2025.
//

// CoinDetailView.swift

// En CoinDetailView.swift

import SwiftUI
import Charts

struct CoinDetailView: View {
    
    @StateObject private var viewModel: CoinDetailViewModel
    let coin: CryptoCoin
    
    // 1. AÑADE un @State para el rango seleccionado
    @State private var selectedTimeRange: TimeRange = .week // Inicia en "7d"

    init(coin: CryptoCoin) {
        self.coin = coin
        _viewModel = StateObject(wrappedValue: CoinDetailViewModel(coinId: coin.id))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // ... Tu cabecera (AsyncImage, Text, etc.) no cambia ...
                
                // 2. AÑADE EL PICKER (selector) aquí
                Picker("Rango de tiempo", selection: $selectedTimeRange) {
                    ForEach(TimeRange.allCases) { range in
                        Text(range.displayName).tag(range)
                    }
                }
                .pickerStyle(.segmented) // Estilo de botones
                .padding(.horizontal)

                
                // 3. Esta sección de 'if isLoadingChart' no cambia
                if viewModel.isLoadingChart {
                    ProgressView("Cargando gráfico...")
                        .frame(height: 300)
                } else if !viewModel.chartDataPoints.isEmpty {
                    Chart(viewModel.chartDataPoints) { dataPoint in
                        LineMark(
                            x: .value("Fecha", dataPoint.date),
                            y: .value("Precio", dataPoint.price)
                        )
                        .foregroundStyle(coin.priceChange24h ?? 0 >= 0 ? .green : .red)
                    }
                    .chartYScale(domain: .automatic(includesZero: false))
                    .frame(height: 300)
                    .padding()
                    
                } else {
                    Text("No hay datos del gráfico disponibles.")
                        .frame(height: 300)
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle(coin.name)
        
        .navigationBarTitleDisplayMode(.inline)
        
        // 4. MODIFICA el .task para que use el estado
        .task {
            // Carga los datos para el rango inicial
            await viewModel.loadChartData(timeRange: selectedTimeRange)
        }
        // 5. AÑADE .onChange para reaccionar a los cambios del Picker
        .onChange(of: selectedTimeRange) { newRange in
            // Cuando el usuario toca "24h", "7d" o "1a",
            // crea una nueva Tarea (Task) para cargar esos datos
            Task {
                await viewModel.loadChartData(timeRange: newRange)
            }
        }
    }
}

// ... Tu #Preview no cambia ...

#Preview {
    let previewCoin = CryptoCoin(
        id: "bitcoin",
        symbol: "btc",
        name: "Bitcoin",
        image: "https://assets.coingecko.com/coins/images/1/large/bitcoin.png?1547033579",
        currentPrice: 60000.0,
        priceChange24h: 1.5
    )
    
    NavigationStack {
        CoinDetailView(coin: previewCoin)
    }
}
