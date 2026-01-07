//
//  ContentView.swift
//  CryptoTown
//


import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = CryptoViewModel()
     
    var body: some View {
        NavigationStack {
            VStack {
                if viewModel.isLoading {
                    ProgressView("Cargando cotizaciones...")
                } else {
                    
                    // --- INICIO DEL CAMBIO ---
                    // 'List' sigue siendo la misma
                    List(viewModel.coins) { coin in
                        
                        // 1. Envolvemos la fila entera en un NavigationLink
                        NavigationLink(destination: CoinDetailView(coin: coin)) {
                            
                            // 2. El 'label' del Link es el HStack que ya tenías.
                            //    (Este código no cambia, solo se "mueve" adentro)
                            HStack(spacing: 12) {
                                AsyncImage(url: URL(string: coin.image)) { image in
                                    image.resizable()
                                        .aspectRatio(contentMode: .fit)
                                } placeholder: {
                                    ProgressView()
                                }
                                .frame(width: 40, height: 40)
                                
                                VStack(alignment: .leading) {
                                    Text(coin.name)
                                        .font(.headline)
                                    Text(coin.symbol.uppercased())
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                VStack(alignment: .trailing) {
                                    Text(coin.currentPrice, format: .currency(code: "USD"))
                                        .font(.headline)
                                    Text(String(format: "%.2f%%", coin.priceChange24h ?? 0))
                                        .font(.caption)
                                        .foregroundColor((coin.priceChange24h ?? 0) >= 0 ? .green : .red)
                                }
                            }
                        } // Fin del NavigationLink
                    } // Fin de la List
                    // --- FIN DEL CAMBIO ---
                    
                }
            }
            .navigationTitle("Criptomonedas")
            .task {
                await viewModel.loadData()
            }
        }
    }
}

#Preview {
    ContentView()
}
