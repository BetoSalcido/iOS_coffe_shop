//
//  DeliveryAddressesView.swift
//  CoffeeShop
//

import SwiftUI

struct DeliveryAddressesView: View {
    @State private var viewModel: DeliveryAddressesViewModel

    private let service: any DeliveryAddressesProviding

    init(service: any DeliveryAddressesProviding) {
        self.service = service
        _viewModel = State(wrappedValue: DeliveryAddressesViewModel(service: service))
    }

    var body: some View {
        @Bindable var viewModel = viewModel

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
                    viewModel.handleAddNewAddress()
                }
            case .loaded, .refreshing:
                detailContent(viewModel.addresses)
            }
            
        }
        .navigationTitle("Delivery Addresses")
        .navigationBarTitleDisplayMode(.inline)
        .blackNavigationBarStyle()
        .navigationDestination(item: $viewModel.formRoute) { mode in
            AddNewAddressView(service: service, mode: mode)
                .id(mode)
        }
        .onChange(of: viewModel.formRoute) { _, route in
            if route == nil {
                viewModel.handleRefresh()
            }
        }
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
                        viewModel.handleEditAddress(item)
                    }

                }
            }
            .padding(.top)
        }
        
        AppButton(iconName: "DeliveryAddPinIcon",
                  title: "Add New Address",
                  color: Color.Delivery.formButtonText,
                  background: Color.Delivery.button,
                  onTap: { viewModel.handleAddNewAddress() })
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
