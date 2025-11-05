//
//  Theme.swift
//  MoneyBee
//
//  Design system for money.bee app
//

import SwiftUI

struct Theme {

    // MARK: - Colors

    struct Colors {
        /// Peachy orange - Primary brand color (#F5B894)
        static let peachyOrange = Color(hex: "F5B894")

        /// Cream background (#FAF7F2)
        static let creamBackground = Color(hex: "FAF7F2")

        /// Dark text for contrast
        static let darkText = Color(hex: "2C2C2C")

        /// Light text for secondary information
        static let lightText = Color(hex: "8B8B8B")

        /// Success green for positive indicators
        static let success = Color(hex: "6FCF97")

        /// Warning red for overspending
        static let warning = Color(hex: "EB5757")

        /// Card background - slightly darker cream
        static let cardBackground = Color.white.opacity(0.8)
    }

    // MARK: - Typography

    struct Typography {
        /// Cochin for numbers - iOS system font
        static let numberFont = "Cochin"

        /// Concert One for headers - Custom font (must be added to project)
        static let headerFont = "ConcertOne-Regular"

        /// System font for body text
        static let bodyFont = Font.system(.body, design: .rounded)
    }

    // MARK: - Spacing

    struct Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }

    // MARK: - Corner Radius

    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let xl: CGFloat = 32
    }

    // MARK: - Shadows

    struct Shadow {
        static let card = ShadowStyle(
            color: Color.black.opacity(0.05),
            radius: 8,
            x: 0,
            y: 4
        )

        static let button = ShadowStyle(
            color: Color.black.opacity(0.1),
            radius: 4,
            x: 0,
            y: 2
        )
    }
}

// MARK: - Shadow Style Helper

struct ShadowStyle {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

// MARK: - Color Extension for Hex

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
}

// MARK: - Font Extensions

extension Font {
    /// Cochin font for numbers
    static func cochin(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        return .custom(Theme.Typography.numberFont, size: size)
    }

    /// Concert One font for headers
    static func concertOne(_ size: CGFloat) -> Font {
        return .custom(Theme.Typography.headerFont, size: size)
    }
}

// MARK: - View Modifiers

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Theme.Colors.cardBackground)
            .cornerRadius(Theme.CornerRadius.large)
            .shadow(
                color: Theme.Shadow.card.color,
                radius: Theme.Shadow.card.radius,
                x: Theme.Shadow.card.x,
                y: Theme.Shadow.card.y
            )
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
}
