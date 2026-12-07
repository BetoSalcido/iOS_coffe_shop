//
//  DeliveryAddressesViewModel.swift
//  CoffeeShop
//

import Foundation
import Observation

@Observable @MainActor
final class DeliveryAddressesViewModel {
    enum LoadState: Equatable {
        case loading
        case refreshing
        case failed(String)
        case refreshFailed(String)
        case loaded
    }

    private(set) var addresses: [DeliveryAddress] = []
    private(set) var loadState: LoadState = .loading
    private(set) var actionError: String?
    var formRoute: DeliveryAddressFormMode?

    private let service: any DeliveryAddressesProviding

    init(service: any DeliveryAddressesProviding) {
        self.service = service
        Task { await load() }
    }
}

// MARK: - Private Methods
private extension DeliveryAddressesViewModel {

    func load() async {
        loadState = .loading
        await fetchAddresses(isRefresh: false)
    }

    func fetchAddresses(isRefresh: Bool) async {
        if isRefresh {
            loadState = .refreshing
        }

        do {
            addresses = try await service.fetchDeliveryAddresses()
            loadState = .loaded
        } catch {
            if addresses.isEmpty {
                addresses = []
                loadState = isRefresh
                    ? .refreshFailed(error.localizedDescription)
                    : .failed(error.localizedDescription)
            } else {
                loadState = .loaded
            }
        }
    }

    func save(form: DeliveryAddressForm, id: String?) async {
        do {
            if let id {
                try await service.updateDeliveryAddress(id: id, form: form)
            } else {
                try await service.addDeliveryAddress(form)
            }
            actionError = nil
            await fetchAddresses(isRefresh: true)
        } catch {
            actionError = error.localizedDescription
        }
    }

    func applyDefaultLocally(id: String) {
        addresses = addresses.map { address in
            var copy = address
            copy.isDefault = address.id == id
            return copy
        }
    }
}

// MARK: - Public Methods
extension DeliveryAddressesViewModel {
    func handleRetryLoad() {
        Task { await load() }
    }

    /// Reloads the list without replacing it with the full-screen loader.
    func handleRefresh() {
        Task { await fetchAddresses(isRefresh: true) }
    }

    func handleAddNewAddress() {
        formRoute = .add
    }

    func handleEditAddress(_ address: DeliveryAddress) {
        formRoute = .edit(address)
    }

    func handleAddAddress(_ form: DeliveryAddressForm) {
        Task { await save(form: form, id: nil) }
    }

    func handleUpdateAddress(id: String, form: DeliveryAddressForm) {
        Task { await save(form: form, id: id) }
    }

    func handleDeleteAddress(id: String) {
        Task {
            do {
                try await service.deleteDeliveryAddress(id: id)
                actionError = nil
                await fetchAddresses(isRefresh: true)
            } catch {
                actionError = error.localizedDescription
            }
        }
    }

    /// Selects an address as the default. Updates the list immediately, then persists.
    func handleSelectDefault(_ address: DeliveryAddress) {
        guard address.isDefault == false else { return }
        applyDefaultLocally(id: address.id)

        Task {
            do {
                try await service.setDefaultDeliveryAddress(id: address.id)
                actionError = nil
            } catch {
                actionError = error.localizedDescription
                await fetchAddresses(isRefresh: true)
            }
        }
    }
    
}
