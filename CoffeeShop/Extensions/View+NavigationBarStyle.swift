//
//  View+NavigationBarStyle.swift
//  CoffeeShop
//

import SwiftUI

extension View {
    /// Navigation bar controls follow the device appearance.
    /// Light uses the dark title color. Dark uses the light title color.
    func blackNavigationBarStyle() -> some View {
        modifier(BlackNavigationBarStyle())
    }
}

private struct BlackNavigationBarStyle: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .tint(Color.NavigationBar.title)
            .toolbarColorScheme(colorScheme, for: .navigationBar)
    }
}
