//
//  AppButton.swift
//  CoffeeShop
//

import SwiftUI

/// Full-width button for a title and an optional asset icon.
///
/// Pass colors from the screen (`Color.Delivery`, `Color.Payment`, `Color.Buttons`).
/// `color` tints the title and the icon. `background` fills the bar. `borderColor`
/// draws a 1-point stroke when it is set. `font` and `fontWeight` style the title;
/// the defaults are `.title3` and `.semibold`.
///
/// `iconName` is an asset-catalog name. Leave it `nil` for a text-only button.
/// The fill, the height, and the stroke sit inside the label, so a tap anywhere
/// on the bar calls `onTap`.
struct AppButton: View {
    var iconName: String? = nil
    var title: String
    var color: Color = .white
    var font: Font = .title3
    var fontWeight: Font.Weight = .semibold
    var background: Color
    var borderColor: Color? = nil
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 8) {
                if let iconName, !iconName.isEmpty {
                    Image(iconName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 18, height: 18)
                        .foregroundStyle(color)
                }

                Text(title)
                    .font(font.weight(fontWeight))
                    .foregroundStyle(color)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: .black.opacity(0.35), radius: 8, y: 4)
            .overlay {
                if let borderColor {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(borderColor, lineWidth: 1)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview("Filled") {
    AppButton(
        iconName: "DeliverySaveIcon",
        title: "Save address",
        background: Color.Delivery.formButton,
        onTap: {}
    )
    .padding()
}

#Preview("Bordered") {
    AppButton(
        title: "Cancel",
        color: Color.Delivery.formTitle,
        background: Color.Delivery.formCard,
        borderColor: Color.Delivery.formCardBorder,
        onTap: {}
    )
    .padding()
}
