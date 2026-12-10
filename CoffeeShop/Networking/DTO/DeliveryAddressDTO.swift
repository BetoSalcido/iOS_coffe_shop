//
//  DeliveryAddressDTO.swift
//  CoffeeShop
//

import Foundation

/// API model aligned with Supabase `delivery_addresses` (decoded via `.convertFromSnakeCase`).
struct DeliveryAddressDTO: Decodable {
    let id: String
    let label: String
    let category: String
    let street: String
    let details: String
    let zipCode: String
    let city: String
    let state: String
    let instructions: String
    let latitude: Double?
    let longitude: Double?
    let isDefault: Bool
}

struct DeliveryAddressInsertDTO: Encodable {
    let userId: String
    let label: String
    let category: String
    let street: String
    let details: String
    let zipCode: String
    let city: String
    let state: String
    let instructions: String
    let latitude: Double?
    let longitude: Double?
    let isDefault: Bool

    enum CodingKeys: String, CodingKey {
        case userId = "user_id"
        case label
        case category
        case street
        case details
        case zipCode = "zip_code"
        case city
        case state
        case instructions
        case latitude
        case longitude
        case isDefault = "is_default"
    }
}

struct DeliveryAddressUpdateDTO: Encodable {
    let label: String
    let category: String
    let street: String
    let details: String
    let zipCode: String
    let city: String
    let state: String
    let instructions: String
    let latitude: Double?
    let longitude: Double?
    let isDefault: Bool

    enum CodingKeys: String, CodingKey {
        case label
        case category
        case street
        case details
        case zipCode = "zip_code"
        case city
        case state
        case instructions
        case latitude
        case longitude
        case isDefault = "is_default"
    }
}

struct DeliveryAddressDefaultUpdateDTO: Encodable {
    let isDefault: Bool

    enum CodingKeys: String, CodingKey {
        case isDefault = "is_default"
    }
}

extension DeliveryAddressDTO {

    func toDomain() -> DeliveryAddress {
        DeliveryAddress(
            id: id,
            label: label,
            category: DeliveryAddressCategory(rawValue: category) ?? .home,
            street: street,
            details: details,
            zipCode: zipCode,
            city: city,
            state: state,
            instructions: instructions,
            latitude: latitude,
            longitude: longitude,
            isDefault: isDefault
        )
    }
}
