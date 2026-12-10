//
//  DeliveryAddressesRouter.swift
//  CoffeeShop
//

import Foundation

/// Supabase PostgREST routes for `delivery_addresses`.
enum DeliveryAddressesRouter: URLRequestConvertible {
    case fetchAddresses(userId: String)
    case addAddress(DeliveryAddressInsertDTO)
    case updateAddress(id: String, userId: String, payload: DeliveryAddressUpdateDTO)
    case setDefault(id: String, userId: String)
    case clearDefault(userId: String)
    case deleteAddress(id: String, userId: String)

    private var method: HTTPMethod {
        switch self {
        case .fetchAddresses:
            return .get
        case .addAddress:
            return .post
        case .updateAddress, .setDefault, .clearDefault:
            return .patch
        case .deleteAddress:
            return .delete
        }
    }

    func makeURLRequest() throws -> URLRequest {
        let base = NetworkingService.APIConfig.restBaseURL
        let url: URL

        switch self {
        case .fetchAddresses(let userId):
            var components = URLComponents(string: base + "/delivery_addresses")
            components?.queryItems = [
                URLQueryItem(
                    name: "select",
                    value: "id,label,category,street,details,zip_code,city,state,instructions,latitude,longitude,is_default"
                ),
                URLQueryItem(name: "user_id", value: "eq.\(userId)"),
                URLQueryItem(name: "order", value: "is_default.desc,created_at.desc"),
            ]
            guard let built = components?.url else {
                throw NetworkingService.NetworkError.invalidURL
            }
            url = built

        case .addAddress:
            guard let built = URL(string: base + "/delivery_addresses") else {
                throw NetworkingService.NetworkError.invalidURL
            }
            url = built

        case .updateAddress(let id, let userId, _),
             .setDefault(let id, let userId),
             .deleteAddress(let id, let userId):
            var components = URLComponents(string: base + "/delivery_addresses")
            components?.queryItems = [
                URLQueryItem(name: "id", value: "eq.\(id)"),
                URLQueryItem(name: "user_id", value: "eq.\(userId)"),
            ]
            guard let built = components?.url else {
                throw NetworkingService.NetworkError.invalidURL
            }
            url = built

        case .clearDefault(let userId):
            var components = URLComponents(string: base + "/delivery_addresses")
            components?.queryItems = [
                URLQueryItem(name: "user_id", value: "eq.\(userId)"),
                URLQueryItem(name: "is_default", value: "eq.true"),
            ]
            guard let built = components?.url else {
                throw NetworkingService.NetworkError.invalidURL
            }
            url = built
        }

        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue

        switch self {
        case .addAddress(let payload):
            request.httpBody = try JSONEncoder().encode(payload)
        case .updateAddress(_, _, let payload):
            request.httpBody = try JSONEncoder().encode(payload)
        case .setDefault:
            request.httpBody = try JSONEncoder().encode(
                DeliveryAddressDefaultUpdateDTO(isDefault: true)
            )
        case .clearDefault:
            request.httpBody = try JSONEncoder().encode(
                DeliveryAddressDefaultUpdateDTO(isDefault: false)
            )
        case .fetchAddresses, .deleteAddress:
            break
        }

        if method == .post || method == .patch || method == .delete {
            request.setValue("return=minimal", forHTTPHeaderField: "Prefer")
        }

        return request
    }
}
