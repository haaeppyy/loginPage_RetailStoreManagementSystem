//
//  RSMSTypography.swift
//  LoginPage — RSMS Design System
//
//  SF Pro–based typographic scale for the RSMS application.
//  Spacious, minimal and premium — Apple HIG compliant.
//

import SwiftUI


extension Font {

    // ─── Display ───────────────────────────────────────────────────────────────
    /// 34pt  Largetitle  — screen heroes
    static let rsmsDisplay: Font       = .system(size: 34, weight: .bold,   design: .default)

    /// 28pt  Title 1     — section headings
    static let rsmsTitle1: Font        = .system(size: 28, weight: .bold,   design: .default)

    /// 22pt  Title 2     — card titles
    static let rsmsTitle2: Font        = .system(size: 22, weight: .semibold, design: .default)

    /// 20pt  Title 3     — sub-section titles
    static let rsmsTitle3: Font        = .system(size: 20, weight: .semibold, design: .default)

    // ─── Body ──────────────────────────────────────────────────────────────────
    /// 17pt  Body        — primary reading content
    static let rsmsBody: Font          = .system(size: 17, weight: .regular, design: .default)

    /// 17pt  Body Bold   — emphasis
    static let rsmsBodyBold: Font      = .system(size: 17, weight: .semibold, design: .default)

    /// 15pt  Subheadline — supporting labels
    static let rsmsSubheadline: Font   = .system(size: 15, weight: .regular, design: .default)

    /// 15pt  Subheadline Medium
    static let rsmsSubheadlineMedium: Font = .system(size: 15, weight: .medium, design: .default)

    // ─── Caption ───────────────────────────────────────────────────────────────
    /// 13pt  Caption 1
    static let rsmsCaption1: Font      = .system(size: 13, weight: .regular, design: .default)

    /// 13pt  Caption 1 Medium
    static let rsmsCaption1Medium: Font = .system(size: 13, weight: .medium, design: .default)

    /// 11pt  Caption 2
    static let rsmsCaption2: Font      = .system(size: 11, weight: .regular, design: .default)

    // ─── Button Labels ─────────────────────────────────────────────────────────
    /// 17pt  Callout semibold — primary buttons
    static let rsmsButtonPrimary: Font = .system(size: 17, weight: .semibold, design: .default)

    /// 15pt  Callout medium — secondary buttons
    static let rsmsButtonSecondary: Font = .system(size: 15, weight: .medium, design: .default)

    // ─── Input ─────────────────────────────────────────────────────────────────
    static let rsmsInput: Font         = .system(size: 16, weight: .regular, design: .default)
    static let rsmsInputLabel: Font    = .system(size: 13, weight: .semibold, design: .default)
}


extension View {
    /// Apply standard RSMS line spacing for body text
    func rsmsBodySpacing() -> some View {
        self.lineSpacing(4)
    }
}
