// MARK: - Delivery address preview helpers

import Foundation

extension DeveloperPreview {

    /// Sample saved addresses. IDs match `012_delivery_addresses_seed.sql`.
    var deliveryAddresses: [DeliveryAddress] {
        [
            makeDeliveryAddress(
                id: "d4000001-0001-4001-8001-000000000001",
                label: "Home",
                category: .home,
                street: "123 Market Street",
                details: "Apt 4B",
                zipCode: "94105",
                city: "San Francisco",
                state: "CA",
                instructions: "Ring the doorbell",
                latitude: 37.7749,
                longitude: -122.4194,
                isDefault: true
            ),
            makeDeliveryAddress(
                id: "d4000001-0001-4001-8001-000000000002",
                label: "Office",
                category: .office,
                street: "500 Howard Street",
                details: "Floor 12",
                zipCode: "94105",
                city: "San Francisco",
                state: "CA",
                instructions: "Call when you arrive",
                latitude: 37.7890,
                longitude: -122.4010,
                isDefault: false
            ),
            makeDeliveryAddress(
                id: "d4000001-0001-4001-8001-000000000003",
                label: "Parents",
                category: .parents,
                street: "88 Oak Street",
                details: "",
                zipCode: "94607",
                city: "Oakland",
                state: "CA",
                instructions: "",
                latitude: 37.8044,
                longitude: -122.2712,
                isDefault: false
            ),
        ]
    }

    var emptyDeliveryAddresses: [DeliveryAddress] { [] }

    func makeDeliveryAddress(
        id: String,
        label: String,
        category: DeliveryAddressCategory,
        street: String,
        details: String,
        zipCode: String,
        city: String,
        state: String,
        instructions: String,
        latitude: Double?,
        longitude: Double?,
        isDefault: Bool
    ) -> DeliveryAddress {
        DeliveryAddress(
            id: id,
            label: label,
            category: category,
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
    
    var categoryList: [DeliveryAddressCategoryItem] {
        [
            DeliveryAddressCategoryItem(id: "1", isActive: true, category: .home),
            DeliveryAddressCategoryItem(id: "2", isActive: false, category: .office),
            DeliveryAddressCategoryItem(id: "3", isActive: false, category: .family),
            DeliveryAddressCategoryItem(id: "1", isActive: false, category: .parents)
        ]
    }
}
