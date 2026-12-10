//
//  DeliveryAddressesService.swift
//  CoffeeShop
//

import Foundation

/// In-memory mock for previews and local development without Supabase.
final class DeliveryAddressesService: DeliveryAddressesProviding {

    private var addresses: [DeliveryAddress]

    init(addresses: [DeliveryAddress] = DeveloperPreview().deliveryAddresses) {
        self.addresses = addresses
    }

    func fetchDeliveryAddresses() async throws -> [DeliveryAddress] {
        addresses.sorted { lhs, rhs in
            if lhs.isDefault != rhs.isDefault { return lhs.isDefault && !rhs.isDefault }
            return lhs.label.localizedCaseInsensitiveCompare(rhs.label) == .orderedAscending
        }
    }

    func addDeliveryAddress(_ form: DeliveryAddressForm) async throws {
        try form.validate()

        if form.setAsDefault {
            clearDefault()
        }

        addresses.append(
            DeliveryAddress(
                id: UUID().uuidString,
                label: form.trimmedLabel,
                category: form.category,
                street: form.trimmedStreet,
                details: form.trimmedDetails,
                zipCode: form.trimmedZipCode,
                city: form.trimmedCity,
                state: form.trimmedState,
                instructions: form.trimmedInstructions,
                latitude: form.latitude,
                longitude: form.longitude,
                isDefault: form.setAsDefault || addresses.isEmpty
            )
        )
    }

    func updateDeliveryAddress(id: String, form: DeliveryAddressForm) async throws {
        try form.validate()
        guard let index = addresses.firstIndex(where: { $0.id == id }) else {
            throw DeliveryAddressesError.missingAddress
        }

        if form.setAsDefault {
            clearDefault()
        }

        addresses[index] = DeliveryAddress(
            id: id,
            label: form.trimmedLabel,
            category: form.category,
            street: form.trimmedStreet,
            details: form.trimmedDetails,
            zipCode: form.trimmedZipCode,
            city: form.trimmedCity,
            state: form.trimmedState,
            instructions: form.trimmedInstructions,
            latitude: form.latitude,
            longitude: form.longitude,
            isDefault: form.setAsDefault
        )
    }

    func setDefaultDeliveryAddress(id: String) async throws {
        guard addresses.contains(where: { $0.id == id }) else {
            throw DeliveryAddressesError.missingAddress
        }
        addresses = addresses.map { address in
            var copy = address
            copy.isDefault = address.id == id
            return copy
        }
    }

    func deleteDeliveryAddress(id: String) async throws {
        guard addresses.contains(where: { $0.id == id }) else {
            throw DeliveryAddressesError.missingAddress
        }
        addresses.removeAll { $0.id == id }
        if !addresses.contains(where: \.isDefault), let firstIndex = addresses.indices.first {
            addresses[firstIndex].isDefault = true
        }
    }

    private func clearDefault() {
        addresses = addresses.map { address in
            var copy = address
            copy.isDefault = false
            return copy
        }
    }
}
