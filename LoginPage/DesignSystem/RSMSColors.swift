//
//  RSMSColors.swift
//  LoginPage — RSMS Design System
//
//  Warm caramel enterprise color palette.
//  This is the single source of truth for all colors used across the
//  Retail Store Management System application.
//

import SwiftUI


extension Color {

    // ─── Backgrounds ───────────────────────────────────────────────────────────
    /// Primary warm off-white background  #FAF8F5
    static let rsmsBackground        = Color(hex: "#FAF8F5")

    /// Pure white card surface           #FFFFFF
    static let rsmsCard              = Color(hex: "#FFFFFF")

    /// Subtle warm secondary surface
    static let rsmsSurface           = Color(hex: "#F2EDE7")

    // ─── Accents ───────────────────────────────────────────────────────────────
    /// Muted Bronze primary accent       #8A6B50
    static let rsmsAccent            = Color(hex: "#8A6B50")

    /// Deeper bronze dark accent         #6B513C
    static let rsmsAccentDark        = Color(hex: "#6B513C")

    /// Pressed / active state
    static let rsmsAccentPressed     = Color(hex: "#725740")

    // ─── Text ──────────────────────────────────────────────────────────────────
    /// Charcoal primary text             #2B2B2B
    static let rsmsPrimaryText       = Color(hex: "#2B2B2B")

    /// Warm mid-tone secondary text      #666666
    static let rsmsSecondaryText     = Color(hex: "#666666")

    /// Tertiary / placeholder text
    static let rsmsTertiaryText      = Color(hex: "#999999")

    // ─── Borders & Dividers ────────────────────────────────────────────────────
    /// Subtle ivory border               #E8E2D9
    static let rsmsBorder            = Color(hex: "#E8E2D9")

    static let rsmsDivider           = Color(hex: "#E8E2D9")

    // Feedback
    static let rsmsSuccess           = Color(hex: "#6B8E6B")
    static let rsmsWarning           = Color(hex: "#C9944A")
    static let rsmsError             = Color(hex: "#C0614A")

    //Shadows
    static let rsmsShadow            = Color(hex: "#000000").opacity(0.02)
    static let rsmsShadowMedium      = Color(hex: "#000000").opacity(0.04)

}


extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red:   Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
