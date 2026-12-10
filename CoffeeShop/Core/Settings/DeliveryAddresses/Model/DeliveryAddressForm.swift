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
    var zipCode: String
    var city: String
    var state: String
    var instructions: String
    var latitude: Double?
    var longitude: Double?
    var setAsDefault: Bool

    init(
        label: String = "",
        category: DeliveryAddressCategory = .home,
        street: String = "",
        details: String = "",
        zipCode: String = "",
        city: String = "",
        state: String = "",
        instructions: String = "",
        latitude: Double? = nil,
        longitude: Double? = nil,
        setAsDefault: Bool = false
    ) {
        self.label = label
        self.category = category
        self.street = street
        self.details = details
        self.zipCode = zipCode
        self.city = city
        self.state = state
        self.instructions = instructions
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
            zipCode: address.zipCode,
            city: address.city,
            state: address.state,
            instructions: address.instructions,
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

    var trimmedZipCode: String {
        zipCode.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var trimmedCity: String {
        city.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var trimmedState: String {
        state.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var trimmedInstructions: String {
        instructions.trimmingCharacters(in: .whitespacesAndNewlines)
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
        guard trimmedZipCode.count <= DeliveryAddressLimit.zipCodeLength else {
            throw DeliveryAddressesError.invalidZipCode
        }
        guard trimmedCity.count <= DeliveryAddressLimit.cityLength else {
            throw DeliveryAddressesError.invalidCity
        }
        guard trimmedState.count <= DeliveryAddressLimit.stateLength else {
            throw DeliveryAddressesError.invalidState
        }
        guard trimmedInstructions.count <= DeliveryAddressLimit.instructionsLength else {
            throw DeliveryAddressesError.invalidInstructions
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
    static let zipCodeLength = 10
    static let cityLength = 80
    static let stateLength = 40
    static let instructionsLength = 200
    static let latitude = -90.0...90.0
    static let longitude = -180.0...180.0
}
