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
    var zipCode: String
    var city: String
    var state: String
    var instructions: String
    var latitude: Double?
    var longitude: Double?
    var isDefault: Bool
}

struct DeliveryAddressCategoryItem: Identifiable {
    let id: String
    var isActive: Bool
    var category: DeliveryAddressCategory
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
    
    var iconName: String {
        switch self {
        case .family:
            return "DeliveryFamilyIcon"
        case .home:
            return "DeliveryHomeIcon"
        case .office:
            return "DeliveryOfficeIcon"
        case .parents:
            return "DeliveryParentsIcon"
        }
    }
}

extension DeliveryAddressCategoryItem {
    var categoryList: [DeliveryAddressCategoryItem] {
        [
            DeliveryAddressCategoryItem(id: "1", isActive: true, category: .home),
            DeliveryAddressCategoryItem(id: "2", isActive: true, category: .office),
            DeliveryAddressCategoryItem(id: "3", isActive: true, category: .family),
            DeliveryAddressCategoryItem(id: "1", isActive: true, category: .parents)
        ]
    }
}
