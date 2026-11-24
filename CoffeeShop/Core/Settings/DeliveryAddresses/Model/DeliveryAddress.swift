//
//  DeliveryAddress.swift
//  CoffeeShop
//

import Foundation

/// Saved delivery destination. `category` matches the address icons already in the catalog.
struct DeliveryAddress: Identifiable, Hashable {
    let id: String
    var label: String
    var category: DeliveryAddressCategory
    var street: String
    var details: String
    var latitude: Double?
    var longitude: Double?
    var isDefault: Bool
}

enum DeliveryAddressCategory: String, Codable, CaseIterable, Hashable {
    case home
    case office
    case parents
    case family

    var displayName: String {
        switch self {
        case .home: return "Home"
        case .office: return "Office"
        case .parents: return "Parents"
        case .family: return "Family"
        }
    }
}
