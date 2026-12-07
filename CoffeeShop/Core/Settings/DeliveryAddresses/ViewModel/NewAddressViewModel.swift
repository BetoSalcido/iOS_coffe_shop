//
//  NewAddressViewModel.swift
//  CoffeeShop
//
//  Created by Beto Salcido on 07/12/26.
//

import Foundation
import Observation

@Observable @MainActor
final class NewAddressViewModel {
    enum LoadState: Equatable {
        case loading
        case failed(String)
        case loaded
    }

    let mode: DeliveryAddressFormMode
    private(set) var userAddress: DeliveryAddressForm
    private(set) var loadState: LoadState = .loading
    private(set) var actionError: String?

    private let service: any DeliveryAddressesProviding

    init(
        service: any DeliveryAddressesProviding,
        mode: DeliveryAddressFormMode = .add
    ) {
        self.service = service
        self.mode = mode
        switch mode {
        case .add:
            userAddress = DeliveryAddressForm()
        case .edit(let address):
            userAddress = .editing(address)
        }
    }
}

// MARK: - Private Methods
private extension NewAddressViewModel {
    

}

// MARK: - Public Methods
extension NewAddressViewModel {

}
