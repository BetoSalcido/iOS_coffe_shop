//
//  DeliveryAddressesView.swift
//  CoffeeShop
//

import SwiftUI

struct DeliveryAddressesView: View {
    @State private var viewModel: DeliveryAddressesViewModel

    init(service: any DeliveryAddressesProviding) {
        _viewModel = State(wrappedValue: DeliveryAddressesViewModel(service: service))
    }

    var body: some View {
        Group {
            switch viewModel.loadState {
            case .loading:
                InlineLoadingView(message: "Loading Delivery Addresses…")
            case .refreshing where viewModel.addresses.isEmpty:
                InlineLoadingView(message: "Loading Delivery Addresses…")
            case .failed(let string), .refreshFailed(let string):
                InlineErrorView(
                    title: "Ups... Something wen't wrong",
                    message: string,
                    onRetry: { viewModel.handleRetryLoad() }
                )
            case .loaded where viewModel.addresses.isEmpty:
                DeliveryEmptyStateView {
                    viewModel.handleEmtpyState()
                }
            case .loaded, .refreshing:
                detailContent(viewModel.addresses)
            }
            
        }
        .navigationTitle("Delivery Addresses")
        .navigationBarTitleDisplayMode(.inline)
        .blackNavigationBarStyle()
        
    }
    
    @ViewBuilder
    private func detailContent(_ deliveryAddress: [DeliveryAddress]) -> some View {
        DeliveryHeaderView()
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.addresses) { item in
                    DeliveryAddressListItemView(data: item) {
                        viewModel.handleSelectDefault(item)
                    } onEditTap: {
                        // TODO: Behavior will be added later.
                    }

                }
            }
            .padding(.top)
        }
        
        AppButton(iconName: "DeliveryAddPinIcon",
                  title: "Add New Address",
                  color: Color.Delivery.formButtonText,
                  background: Color.Delivery.button,
                  onTap: {})
        .padding(.horizontal)
        .padding(.bottom, 20)
    }
}

#Preview("Light") {
    NavigationStack {
        DeliveryAddressesView(service: AppServiceProvider.live.deliveryAddresses)
    }
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    NavigationStack {
        DeliveryAddressesView(service: AppServiceProvider.live.deliveryAddresses)
    }
    .preferredColorScheme(.dark)
}
