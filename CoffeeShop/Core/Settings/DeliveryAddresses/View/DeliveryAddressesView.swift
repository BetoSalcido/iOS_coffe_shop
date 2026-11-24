//
//  DeliveryAddressesView.swift
//  CoffeeShop
//

import SwiftUI

struct DeliveryAddressesView: View {
    @State private var viewModel = DeliveryAddressesViewModel()

    var body: some View {
        Group {
            DeliveryHeaderView()
        }
        .navigationTitle("Delivery Addresses")
        .navigationBarTitleDisplayMode(.inline)
        .blackNavigationBarStyle()
        
    }
}

#Preview("Light") {
    NavigationStack {
        DeliveryAddressesView()
    }
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    NavigationStack {
        DeliveryAddressesView()
    }
    .preferredColorScheme(.dark)
}
