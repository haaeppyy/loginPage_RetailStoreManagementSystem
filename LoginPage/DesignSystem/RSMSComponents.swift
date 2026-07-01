//
//  RSMSComponents.swift
//  LoginPage — RSMS Design System
//
//  Reusable view modifiers and component primitives shared across
//  every screen of the Retail Store Management System.
//

import SwiftUI

struct RSMSCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .background(Color.rsmsCard)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .shadow(color: Color.rsmsShadow, radius: 12, x: 0, y: 4)
            .shadow(color: Color.rsmsShadow.opacity(0.5), radius: 2, x: 0, y: 1)
    }
}

// MARK: - Primary Button

struct RSMSPrimaryButton: View {
    let title: String
    let icon: String?
    let action: () -> Void
    @State private var isPressed = false

    init(title: String, icon: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.icon  = icon
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                }
                Text(title)
                    .font(.rsmsButtonPrimary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .foregroundColor(.white)
            .background(
                LinearGradient(
                    colors: [Color(hex: "#C4884E"), Color(hex: "#9B6A3C")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .shadow(color: Color.rsmsAccent.opacity(0.40), radius: 12, x: 0, y: 6)
            .shadow(color: Color.rsmsAccent.opacity(0.20), radius: 4, x: 0, y: 2)
            .scaleEffect(isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.7), value: isPressed)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true  }
                .onEnded   { _ in isPressed = false }
        )
    }
}

// MARK: - Secondary Button (Microsoft / Outlined)

struct RSMSSecondaryButton: View {
    let title: String
    let leadingContent: AnyView?
    let action: () -> Void
    @State private var isPressed = false

    init(title: String, leadingContent: AnyView? = nil, action: @escaping () -> Void) {
        self.title = title
        self.leadingContent = leadingContent
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if let leadingContent {
                    leadingContent
                }
                Text(title)
                    .font(.rsmsButtonPrimary)
                    .foregroundColor(.rsmsPrimaryText)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color.rsmsCard)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(Color.rsmsAccent, lineWidth: 1.5)
            )
            .shadow(color: Color.rsmsShadow, radius: 8, x: 0, y: 3)
            .scaleEffect(isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.25, dampingFraction: 0.7), value: isPressed)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true  }
                .onEnded   { _ in isPressed = false }
        )
    }
}

// MARK: - Text Field

struct RSMSTextField: View {
    let label: String
    let placeholder: String
    let icon: String
    @Binding var text: String
    var isSecure: Bool = false
    var showToggle: Bool = false
    @State private var showPassword = false
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.rsmsInputLabel)
                .foregroundColor(.rsmsPrimaryText)
                .tracking(0.3)

            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(isFocused ? .rsmsAccent : .rsmsTertiaryText)
                    .frame(width: 20)
                    .animation(.easeInOut(duration: 0.2), value: isFocused)

                Group {
                    if isSecure && !showPassword {
                        SecureField(placeholder, text: $text)
                    } else {
                        TextField(placeholder, text: $text)
                    }
                }
                .font(.rsmsInput)
                .foregroundColor(.rsmsPrimaryText)
                .focused($isFocused)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)

                if showToggle {
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            showPassword.toggle()
                        }
                    } label: {
                        Image(systemName: showPassword ? "eye" : "eye.slash")
                            .font(.system(size: 16, weight: .regular))
                            .foregroundColor(.rsmsTertiaryText)
                    }
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 56)
            .background(Color.rsmsBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(
                        isFocused ? Color.rsmsAccent : Color.rsmsBorder,
                        lineWidth: isFocused ? 1.5 : 1
                    )
            )
            .animation(.easeInOut(duration: 0.2), value: isFocused)
        }
    }
}

// MARK: - Divider with label

struct RSMSDividerWithLabel: View {
    let label: String

    var body: some View {
        HStack(spacing: 14) {
            Rectangle()
                .fill(Color.rsmsDivider)
                .frame(height: 1)

            Text(label)
                .font(.rsmsCaption1)
                .foregroundColor(.rsmsTertiaryText)
                .fixedSize()

            Rectangle()
                .fill(Color.rsmsDivider)
                .frame(height: 1)
        }
    }
}

// MARK: - Warm Shadow Modifier

struct RSMSShadow: ViewModifier {
    var intensity: ShadowIntensity = .soft

    enum ShadowIntensity { case soft, medium, strong }

    func body(content: Content) -> some View {
        switch intensity {
        case .soft:
            content
                .shadow(color: Color.rsmsShadow, radius: 8, x: 0, y: 3)
        case .medium:
            content
                .shadow(color: Color.rsmsShadowMedium, radius: 14, x: 0, y: 6)
                .shadow(color: Color.rsmsShadow, radius: 4, x: 0, y: 1)
        case .strong:
            content
                .shadow(color: Color.rsmsShadowMedium, radius: 24, x: 0, y: 10)
                .shadow(color: Color.rsmsShadow, radius: 6, x: 0, y: 2)
        }
    }
}

extension View {
    func rsmsShadow(_ intensity: RSMSShadow.ShadowIntensity = .soft) -> some View {
        modifier(RSMSShadow(intensity: intensity))
    }
}
