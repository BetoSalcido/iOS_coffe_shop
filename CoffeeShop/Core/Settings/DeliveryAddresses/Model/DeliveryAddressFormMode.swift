//
//  DeliveryAddressFormMode.swift
//  CoffeeShop
//

import Foundation

/// Add and edit are two intents into `AddNewAddressView`.
/// Edit carries the saved address so the form can prefill it.
enum DeliveryAddressFormMode: Hashable {
    case add
    case edit(DeliveryAddress)
}
