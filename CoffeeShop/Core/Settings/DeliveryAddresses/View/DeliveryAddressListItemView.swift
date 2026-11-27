//
//  DeliveryAddressListItemView.swift
//  CoffeeShop
//
//  Created by Beto Salcido on 26/11/26.
//

import SwiftUI

struct DeliveryAddressListItemView: View {
    
    let data: DeliveryAddress
    let onDefaultTap: () -> Void
    let onEditTap: () -> Void

    private var iconName: String {
        switch data.category {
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
    
    var body: some View {
        Button(action: onDefaultTap) {
            HStack(alignment: .center, spacing: 12) {
                Image(iconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)

                VStack(alignment: .leading, spacing: 4) {
                    Text(data.label)
                        .font(.title3.weight(.medium))
                        .foregroundStyle(Color.Delivery.listItemTitle)

                    Text(data.street)
                        .font(.callout.weight(.light))
                        .foregroundStyle(Color.Delivery.listItemBodyText)

                    Text(data.details)
                        .font(.callout.weight(.light))
                        .foregroundStyle(Color.Delivery.listItemBodyText)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Button(action: onEditTap) {
                    Image("DeliveryEditIcon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 18, height: 18)
                }
            }
            .frame(maxWidth: .infinity, alignment: .center)
            .padding()
            .background(alignment: .trailing) {
                if data.isDefault {
                    UnevenRoundedRectangle(
                        bottomTrailingRadius: 15,
                        topTrailingRadius: 15
                    )
                    .fill(Color.Delivery.listItemBorderActive)
                    .frame(width: 8)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(
                        data.isDefault
                        ? Color.Delivery.listItemBorderActive
                        : Color.Delivery.listItemBorderInactive,
                        lineWidth: 1.0
                    )
            )
            
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal)
    }
}

#Preview("Light") {
    NavigationStack {
        DeliveryAddressListItemView(data: DeveloperPreview().deliveryAddresses[0],
                                    onDefaultTap: {},
                                    onEditTap: {}
        )
    }
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    NavigationStack {
        DeliveryAddressListItemView(data: DeveloperPreview().deliveryAddresses[0],
                                    onDefaultTap: {},
                                    onEditTap: {}
        )
    }
    .preferredColorScheme(.dark)
}
