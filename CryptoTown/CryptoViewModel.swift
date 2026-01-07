//
//  CryptoViewModel.swift
//  CryptoTown
//
//  Created by Juan.A.Roldan on 05/11/2025.
//

import Foundation


// 1. @MainActor asegura que todos los cambios que publicamos
//    (como 'coins' o 'isLoading') ocurran en el hilo principal,
//    lo cual es seguro para la UI.
@MainActor
class CryptoViewModel: ObservableObject {
    
    // 2. Usamos @Published en lugar de @State.
    //    Esto "publicará" los cambios a cualquier vista que esté escuchando.
    @Published var coins: [CryptoCoin] = []
    @Published var isLoading = true
    
    // 3. El ViewModel ahora es dueño del servicio.
    private let cryptoService = CryptoService()

    // 4. Movemos la función 'loadData' EXACTAMENTE como la tenías,
    //    directamente de la Vista al ViewModel.
    func loadData() async {
        do {
            // Cuando 'coins' se actualiza, la vista será notificada.
            coins = try await cryptoService.fetchCoins()
            isLoading = false
        } catch {
            print("Error cargando datos: \(error)")
            // Aquí podrías crear otra variable @Published var errorMessage
            isLoading = false
        }
    }
}
