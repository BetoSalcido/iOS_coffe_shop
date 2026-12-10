//
//  RemoteDeliveryAddressesService.swift
//  CoffeeShop
//

import Foundation

final class RemoteDeliveryAddressesService: DeliveryAddressesProviding {

    private let network: any NetworkProviding
    private let sessionStore: any SessionStoring

    init(network: any NetworkProviding, sessionStore: any SessionStoring) {
        self.network = network
        self.sessionStore = sessionStore
    }

    func fetchDeliveryAddresses() async throws -> [DeliveryAddress] {
        let userId = try requireUserId()
        let rows: [DeliveryAddressDTO] = try await network.request(
            [DeliveryAddressDTO].self,
            router: DeliveryAddressesRouter.fetchAddresses(userId: userId)
        )
        return rows.map { $0.toDomain() }
    }

    func addDeliveryAddress(_ form: DeliveryAddressForm) async throws {
        let userId = try requireUserId()
        try form.validate()

        if form.setAsDefault {
            try await network.perform(DeliveryAddressesRouter.clearDefault(userId: userId))
        }

        let payload = DeliveryAddressInsertDTO(
            userId: userId,
            label: form.trimmedLabel,
            category: form.category.rawValue,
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
        try await network.perform(DeliveryAddressesRouter.addAddress(payload))
    }

    func updateDeliveryAddress(id: String, form: DeliveryAddressForm) async throws {
        let userId = try requireUserId()
        try form.validate()

        if form.setAsDefault {
            try await network.perform(DeliveryAddressesRouter.clearDefault(userId: userId))
        }

        let payload = DeliveryAddressUpdateDTO(
            label: form.trimmedLabel,
            category: form.category.rawValue,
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
        try await network.perform(
            DeliveryAddressesRouter.updateAddress(id: id, userId: userId, payload: payload)
        )
    }

    func setDefaultDeliveryAddress(id: String) async throws {
        let userId = try requireUserId()
        try await network.perform(DeliveryAddressesRouter.clearDefault(userId: userId))
        try await network.perform(DeliveryAddressesRouter.setDefault(id: id, userId: userId))
    }

    func deleteDeliveryAddress(id: String) async throws {
        let userId = try requireUserId()
        try await network.perform(DeliveryAddressesRouter.deleteAddress(id: id, userId: userId))
    }

    private func requireUserId() throws -> String {
        guard let userId = sessionStore.load()?.id else {
            throw DeliveryAddressesError.notAuthenticated
        }
        return userId
    }
}
