//
//  DeliveryAddressForm.swift
//  CoffeeShop
//

import Foundation

/// Values written by add and update. Not a screen.
struct DeliveryAddressForm: Equatable {
    var label: String
    var category: DeliveryAddressCategory
    var street: String
    var details: String
    var latitude: Double?
    var longitude: Double?
    var setAsDefault: Bool

    init(
        label: String = "",
        category: DeliveryAddressCategory = .home,
        street: String = "",
        details: String = "",
        latitude: Double? = nil,
        longitude: Double? = nil,
        setAsDefault: Bool = false
    ) {
        self.label = label
        self.category = category
        self.street = street
        self.details = details
        self.latitude = latitude
        self.longitude = longitude
        self.setAsDefault = setAsDefault
    }

    static func editing(_ address: DeliveryAddress) -> DeliveryAddressForm {
        DeliveryAddressForm(
            label: address.label,
            category: address.category,
            street: address.street,
            details: address.details,
            latitude: address.latitude,
            longitude: address.longitude,
            setAsDefault: address.isDefault
        )
    }

    var trimmedLabel: String {
        label.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var trimmedStreet: String {
        street.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var trimmedDetails: String {
        details.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    func validate() throws {
        guard DeliveryAddressLimit.labelLength.contains(trimmedLabel.count) else {
            throw DeliveryAddressesError.invalidLabel
        }
        guard DeliveryAddressLimit.streetLength.contains(trimmedStreet.count) else {
            throw DeliveryAddressesError.invalidStreet
        }
        guard trimmedDetails.count <= DeliveryAddressLimit.detailsLength else {
            throw DeliveryAddressesError.invalidDetails
        }
        switch (latitude, longitude) {
        case (nil, nil):
            break
        case let (latitude?, longitude?)
            where DeliveryAddressLimit.latitude.contains(latitude)
                && DeliveryAddressLimit.longitude.contains(longitude):
            break
        default:
            throw DeliveryAddressesError.invalidCoordinates
        }
    }
}

enum DeliveryAddressLimit {
    static let labelLength = 1...60
    static let streetLength = 1...200
    static let detailsLength = 200
    static let latitude = -90.0...90.0
    static let longitude = -180.0...180.0
}
