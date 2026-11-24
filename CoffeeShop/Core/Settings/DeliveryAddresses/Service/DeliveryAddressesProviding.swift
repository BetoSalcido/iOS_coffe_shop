//
//  DeliveryAddressesProviding.swift
//  CoffeeShop
//

import Foundation

/// Abstraction for delivery address CRUD. Enables injecting mocks in tests and previews.
protocol DeliveryAddressesProviding: AnyObject {
    func fetchDeliveryAddresses() async throws -> [DeliveryAddress]
    func addDeliveryAddress(_ form: DeliveryAddressForm) async throws
    func updateDeliveryAddress(id: String, form: DeliveryAddressForm) async throws
    func setDefaultDeliveryAddress(id: String) async throws
    func deleteDeliveryAddress(id: String) async throws
}
