//
//  DeliveryEmptyStateView.swift
//  CoffeeShop
//
//  Created by Beto Salcido on 26/11/26.
//

import SwiftUI

struct DeliveryEmptyStateView: View {
    
    let onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .center) {
            Image("DeliveryEmptyMapIcon")
                .resizable()
                .scaledToFit()
                .frame(width: 128, height: 128)
            
            Text("No tienes direcciones guardadas")
                .font(.title2.bold())
                .foregroundStyle(Color.Delivery.title)
            
            Text("Agrega tu casa, oficina o lugar favorito para recibir tus entregas de café artesanal de forma rápida y sin complicaciones")
                .font(.footnote)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color.Delivery.subtitle)
                .padding(.vertical, 10)
            
            Button {
                onTap()
            } label: {
                HStack {
                    Image(systemName: "plus")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                        .foregroundStyle(Color.Delivery.formButtonText)

                    Text("Agrega Nueva Dirección")
                        .font(.callout.bold())
                        .foregroundStyle(Color.Delivery.formButtonText)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(Color.Delivery.formButton)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(.plain)
            .shadow(color: Color.Buttons.primaryBackground.opacity(0.35), radius: 8, y: 4)
        }
        .padding(.horizontal)
    }
}

#Preview("Light") {
    NavigationStack {
        DeliveryEmptyStateView {
            print("Empty State Tapped")
        }
    }
    .preferredColorScheme(.light)
}


#Preview("Dark") {
    NavigationStack {
        DeliveryEmptyStateView {
            print("Empty State Tapped")
        }
    }
    .preferredColorScheme(.dark)
}
