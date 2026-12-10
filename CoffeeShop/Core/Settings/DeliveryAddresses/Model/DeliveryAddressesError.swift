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
    case invalidZipCode
    case invalidCity
    case invalidState
    case invalidInstructions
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
        case .invalidZipCode:
            return "The postal code is too long."
        case .invalidCity:
            return "The city name is too long."
        case .invalidState:
            return "The state name is too long."
        case .invalidInstructions:
            return "The delivery instructions are too long."
        case .invalidCoordinates:
            return "The map pin is not a valid location."
        }
    }
}
