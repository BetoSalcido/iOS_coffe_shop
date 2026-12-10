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
        @Bindable var viewModel = viewModel

        ScrollView(.vertical, showsIndicators: false ) {
            VStack(alignment: .leading, spacing: 15) {
                Text("Ingresa los detalles para tus envios de café.")
                    .font(.body)
                    .foregroundStyle(Color.Delivery
                        .title)
                
                Text("Etiqueta de la dirección")
                    .font(.body.weight(.medium))
                    .foregroundStyle(Color.Delivery.formTitle)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(viewModel.categoryList) { category in
                            AddNewAddressTagsView(ontap: {
                                viewModel.handleSelectCategory(category.category)
                            }, data: category)
                        }
                    }
                }
                
                Text("Nombre o alias personalizado")
                    .font(.body.weight(.medium))
                    .foregroundStyle(Color.Delivery.formTitle)
                
                AppTextField(
                    text: $viewModel.userAddress.label,
                    placeholder: "Nombre",
                    autocapitalization: .words,
                    textColor: Color.Delivery.formFieldText,
                    tint: Color.Delivery.formTitle,
                    placeholderColor: Color.Delivery.formPlaceholder,
                    borderColor: Color.Delivery.formFieldBorder
                )
                    
                Text("Dirección completa")
                        .font(.body.weight(.medium))
                        .foregroundStyle(Color.Delivery.formTitle)
                    
                AppTextField(
                    text: $viewModel.userAddress.street,
                    placeholder: "Dirección",
                    autocapitalization: .words,
                    textColor: Color.Delivery.formFieldText,
                    tint: Color.Delivery.formTitle,
                    placeholderColor: Color.Delivery.formPlaceholder,
                    borderColor: Color.Delivery.formFieldBorder
                )
                
                HStack {
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Ciudad / Municipio")
                                .font(.body.weight(.medium))
                                .foregroundStyle(Color.Delivery.formTitle)
                            
                        AppTextField(
                            text: $viewModel.userAddress.city,
                            placeholder: "Ciudad",
                            autocapitalization: .words,
                            textColor: Color.Delivery.formFieldText,
                            tint: Color.Delivery.formTitle,
                            placeholderColor: Color.Delivery.formPlaceholder,
                            borderColor: Color.Delivery.formFieldBorder
                        )
                    }
                    
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Código Postal")
                                .font(.body.weight(.medium))
                                .foregroundStyle(Color.Delivery.formTitle)
                            
                        AppTextField(
                            text: $viewModel.userAddress.zipCode,
                            placeholder: "Código Postal",
                            keyboardType: .numberPad,
                            textColor: Color.Delivery.formFieldText,
                            tint: Color.Delivery.formTitle,
                            placeholderColor: Color.Delivery.formPlaceholder,
                            borderColor: Color.Delivery.formFieldBorder
                        )
                    }
                }
                
                Text("Instrucciones o Referencia de entrega")
                        .font(.body.weight(.medium))
                        .foregroundStyle(Color.Delivery.formTitle)
                    
                AppTextField(
                    text: $viewModel.userAddress.instructions,
                    placeholder: "Ej. Dejar en recepción",
                    autocapitalization: .sentences,
                    textColor: Color.Delivery.formFieldText,
                    tint: Color.Delivery.formTitle,
                    placeholderColor: Color.Delivery.formPlaceholder,
                    borderColor: Color.Delivery.formFieldBorder,
                    textAreaHeight: 120
                )
            }
            .padding(.horizontal)
        }
        
        Toggle(isOn: $viewModel.userAddress.setAsDefault) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Dirección predeterminada")
                    .font(.callout)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.Delivery.formTitle)

                Text("Usar para envíos recurrentes de cafe.")
                    .font(.footnote)
                    .foregroundStyle(Color.Delivery.formSubtitle)
            }
        }
        .tint(Color.Delivery.formButton)
        .padding(.horizontal, 17)
        .padding(.vertical, 13)
        .frame(minHeight: 62)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(
                    Color.gray,
                    lineWidth: 0.3
                )
        )
        .padding()
        
        AppButton(
            iconName: "DeliverySaveIcon",
            title: "GUARDAR DIRECCIÓN",
            color: Color.Delivery.formButtonText,
            font: .caption,
            fontWeight: .semibold,
            background: Color.Delivery.formButton,
            borderColor: nil,
            onTap: {}
        )
        .padding(.horizontal)
        .padding(.bottom, 10)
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
