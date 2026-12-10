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
    var userAddress: DeliveryAddressForm
    private(set) var categoryList: [DeliveryAddressCategoryItem] = []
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
        
        load()
    }
}

// MARK: - Private Methods
private extension NewAddressViewModel {

    /// Home, office, family, parents. The form's category is the active tag.
    static let categoryOrder: [DeliveryAddressCategory] = [.home, .office, .family, .parents]

    func load() {
        refreshCategoryList()
        loadState = .loaded
    }

    func refreshCategoryList() {
        categoryList = Self.categoryOrder.map { category in
            DeliveryAddressCategoryItem(
                id: category.rawValue,
                isActive: category == userAddress.category,
                category: category
            )
        }
    }

}

// MARK: - Public Methods
extension NewAddressViewModel {

    func handleSelectCategory(_ category: DeliveryAddressCategory) {
        guard userAddress.category != category else { return }
        userAddress.category = category
        refreshCategoryList()
    }

}
