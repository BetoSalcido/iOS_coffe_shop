//
//  DeliveryHeaderView.swift
//  CoffeeShop
//
//  Created by Beto Salcido on 17/11/26.
//

import SwiftUI

struct DeliveryHeaderView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Choose your preferred shipping destination")
                .font(.subheadline)
                .foregroundStyle(Color.Delivery.subtitle)
            
            HStack(spacing: 10) {
                Image("DeliverySearchIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 18, height: 24)
                
                
                Button {
                    print("Search Address")
                } label: {
                    Text("Search saved address...")
                        .font(.footnote)
                        .foregroundStyle(Color.Delivery.searchText)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity)
            .padding(.leading)
            .frame(height: 50)
            .background(Color.Delivery.searchBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(Color.Delivery
                        .searchBorder, lineWidth: 1)
            }
            .padding(.top, 12)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal)

    }
}

#Preview("Dark") {
    NavigationStack {
        DeliveryHeaderView()
    }
    .preferredColorScheme(.dark)
    
}
#Preview("Light") {
    NavigationStack {
        DeliveryHeaderView()
    }
    .preferredColorScheme(.light)
}
