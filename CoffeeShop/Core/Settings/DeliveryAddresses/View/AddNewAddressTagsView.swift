//
//  AddNewAddressTagsView.swift
//  CoffeeShop
//
//  Created by Beto Salcido on 08/12/26.
//

import SwiftUI

struct AddNewAddressTagsView: View {
    
    let ontap: () -> Void
    let data: DeliveryAddressCategoryItem

    private var textColor: Color {
        data.isActive ? Color.Delivery.tagActiveText : Color.Delivery.tagInactiveText
    }

    private var backgroundColor: Color {
        data.isActive ? Color.Delivery.tagActiveBackground : Color.Delivery.tagInactiveBackground
    }

    var body: some View {
        Button(action: ontap) {
            VStack(spacing: 5) {
                Image(data.category.iconName)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 18, height: 18)
                    .foregroundStyle(textColor)

                Text(data.category.displayName)
                    .font(.subheadline)
                    .foregroundStyle(textColor)
            }
            .frame(width: 80, height: 58)
            .padding(5)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(
                        Color.Delivery.cardBorder,
                        lineWidth: 1.0
                    )
            )
        }
    }
}

#Preview("Light") {
    NavigationStack {
        AddNewAddressTagsView(ontap: {}, data: DeveloperPreview().categoryList[0])
    }
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    NavigationStack {
        AddNewAddressTagsView(ontap: {}, data: DeveloperPreview().categoryList[0])
    }
    .preferredColorScheme(.dark)

}
