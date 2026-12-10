//
//  Color+Extension.swift
//  CoffeeShop
//
//  Created by Beto Salcido on 06/10/25.
//

import SwiftUI

extension Color {
    
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
    
    enum NavigationBar {
        static let title = Color("NavigationBarTitle")
    }
    
    enum Buttons {
        static let active = Color("ActiveButton")
        static let inactive = Color("InactiveButton")
        static let primaryBackground = Color("PrimaryButtonBackground")
    }
    
    enum Background {
        static let light = Color("LightBackground")
        static let dark = Color("DarkBackground")
        static let item = Color("ItemBackground")
        static let appBackground = Color("AppBackground")
    }
    
    enum Text {
        static let primary = Color("PrimaryText")
        static let secondary = Color("SecondaryText")
        static let title = Color("TitleText")
        static let primaryButton = Color("PrimaryButtonText")
    }
    
    enum Tag {
        static let primary = Color("TagPrimaryText")
        static let primaryBackgtound = Color("TagPrimaryBackground")
    }
    
    enum TabItem {
        static let color = Color("TabItemColor")
    }
    
    enum List {
        static let background = Color("ListItemBackground")
        static let activeBorder = Color("ListSelectedItemBorderColor")
        static let inavtiveBorder = Color("ListUnSelectedItemBorderColor")
    }

    /// Add Payment Method frame (light and dark).
    enum Payment {
        static let brand = Color("PaymentBrand")
        static let button = Color("PaymentButton")
        static let subtitle = Color("PaymentSubtitle")
        static let placeholder = Color("PaymentPlaceholder")
        static let fieldFill = Color("PaymentFieldFill")
        static let fieldBorder = Color("PaymentFieldBorder")
        static let cardStart = Color("PaymentCardStart")
        static let cardEnd = Color("PaymentCardEnd")
        static let cardLabel = Color("PaymentCardLabel")
        static let surface = Color("PaymentSurface")
        static let bannerFill = Color("PaymentBannerFill")
        static let bannerText = Color("PaymentBannerText")
        static let bannerBorder = Color("PaymentBannerBorder")
        static let emptyStateButtonTitlte = Color("PaymentEmptyStateButton")
        static let deleteBackground = Color("PaymentDeleteBackground")
        static let deleteText = Color("PaymentDeleteText")
        static let borderButton = Color("PaymentDeleteBorder")
        static let removeSurface = Color("PaymentRemoveSurface")
        static let removeBorder = Color("PaymentRemoveBorder")
        static let removeIconFill = Color("PaymentRemoveIconFill")
        static let removeIconBorder = Color("PaymentRemoveIconBorder")
        static let removeTitle = Color("PaymentRemoveTitle")
        static let removeBody = Color("PaymentRemoveBody")
        static let removeChipFill = Color("PaymentRemoveChipFill")
        static let removeChipBorder = Color("PaymentRemoveChipBorder")
        static let removeChipText = Color("PaymentRemoveChipText")
        static let removeChipMuted = Color("PaymentRemoveChipMuted")
        static let removeChipIcon = Color("PaymentRemoveChipIcon")
        static let removeConfirm = Color("PaymentRemoveConfirm")
        static let removeCancelText = Color("PaymentRemoveCancelText")
    }

    /// Delivery Address frames (light and dark).
    enum Delivery {
        static let background = Color("DeliveryBackground")
        static let title = Color("DeliveryTitle")
        static let subtitle = Color("DeliverySubtitle")
        static let brand = Color("DeliveryBrand")
        static let button = Color("DeliveryButton")
        static let buttonText = Color("DeliveryButtonText")
        static let searchFill = Color("DeliverySearchFill")
        static let searchBorder = Color("DeliverySearchBorder")
        static let placeholder = Color("DeliveryPlaceholder")
        static let selectedFill = Color("DeliverySelectedFill")
        static let selectedBorder = Color("DeliverySelectedBorder")
        static let card = Color("DeliveryCard")
        static let cardBorder = Color("DeliveryCardBorder")
        static let selectedIconFill = Color("DeliverySelectedIconFill")
        static let iconFill = Color("DeliveryIconFill")
        static let emptyFill = Color("DeliveryEmptyFill")
        static let mapChip = Color("DeliveryMapChip")
        static let nav = Color("DeliveryNav")
        static let formTitle = Color("DeliveryFormTitle")
        static let formSubtitle = Color("DeliveryFormSubtitle")
        static let formField = Color("DeliveryFormField")
        static let formFieldBorder = Color("DeliveryFormFieldBorder")
        static let formFieldText = Color("DeliveryFormFieldText")
        static let formPlaceholder = Color("DeliveryFormPlaceholder")
        static let formButton = Color("DeliveryFormButton")
        static let formButtonEnd = Color("DeliveryFormButtonEnd")
        static let formButtonText = Color("DeliveryFormButtonText")
        static let formChip = Color("DeliveryFormChip")
        static let formCard = Color("DeliveryFormCard")
        static let formCardBorder = Color("DeliveryFormCardBorder")
        static let formIconFill = Color("DeliveryFormIconFill")
        static let searchBackground = Color("DeliverySearchBackground")
        static let searchText = Color("DeliverySearchTitle")
        static let listItemActive = Color("DeliveryAddressItemActiveBackground")
        static let listItemInactive = Color("DeliveryAddressItemInactiveBackground")
        static let listItemBorderActive = Color("DeliveryAddressItemActiveBorder")
        static let listItemBorderInactive = Color("DeliveryAddressItemInactiveBorder")
        static let listItemTitle = Color("DelivearyListItemTitle")
        static let listItemBodyText = Color("DelivearyListItemBody")
        static let tagActiveText = Color("DeliveryTagActiveText")
        static let tagInactiveText = Color("DeliveryTagInactiveText")
        static let tagActiveBackground = Color("DeliveryTagActiveBackground")
        static let tagInactiveBackground = Color("DeliveryTagInactiveBackground")
        
    }
}
