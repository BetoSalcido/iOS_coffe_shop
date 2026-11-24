//
//  DeliveryAddressesError.swift
//  CoffeeShop
//

import Foundation

enum DeliveryAddressesError: LocalizedError {
    case notAuthenticated
    case missingAddress
    case invalidLabel
    case invalidStreet
    case invalidDetails
    case invalidCoordinates

    var errorDescription: String? {
        switch self {
        case .notAuthenticated:
            return "Sign in to manage delivery addresses."
        case .missingAddress:
            return "That address is no longer saved."
        case .invalidLabel:
            return "Enter a name for this address."
        case .invalidStreet:
            return "Enter a street address."
        case .invalidDetails:
            return "Address details are too long."
        case .invalidCoordinates:
            return "The map pin is not a valid location."
        }
    }
}
