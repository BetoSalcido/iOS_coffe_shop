//
//  AddNewAddressView.swift
//  CoffeeShop
//
//  Created by Beto Salcido on 07/12/26.
//

import SwiftUI

struct AddNewAddressView: View {
    @State private var viewModel: NewAddressViewModel

    init(
        service: any DeliveryAddressesProviding,
        mode: DeliveryAddressFormMode = .add
    ) {
        _viewModel = State(
            wrappedValue: NewAddressViewModel(service: service, mode: mode)
        )
    }

    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview("Light") {
    NavigationStack {
        AddNewAddressView(service: AppServiceProvider.live.deliveryAddresses)
    }
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    NavigationStack {
        AddNewAddressView(service: AppServiceProvider.live.deliveryAddresses)
    }
    .preferredColorScheme(.dark)
}
