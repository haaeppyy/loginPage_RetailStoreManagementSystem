//
//  LoginView.swift
//  LoginPage — RSMS
//
//  Apple HIG Enterprise Redesign - Precision Refinement Pass.
//  Quiet confidence, Warm Ivory background, Charcoal text, Muted Bronze accent.
//  Precision 8-pt spacing grid, sequential ease-out motion, precise focus states.
//

import SwiftUI

enum FocusField: Hashable {
    case email
    case password
}

struct LoginView: View {

    @State private var email      = ""
    @State private var password   = ""
    @State private var showPassword = false

    @FocusState private var focusedField: FocusField?

    // ─── Animation States ─────────────────────────────────────────────────────
    @State private var logoOpacity:   Double  = 0
    @State private var logoOffset:    CGFloat = 4
    
    @State private var titleOpacity:  Double  = 0
    @State private var titleOffset:   CGFloat = 4
    
    @State private var formOpacity:   Double  = 0
    @State private var formOffset:    CGFloat = 4
    
    @State private var buttonOpacity: Double  = 0
    @State private var buttonOffset:  CGFloat = 4
    
    @State private var footerOpacity: Double  = 0
    @State private var footerOffset:  CGFloat = 4

    // ─── Body ─────────────────────────────────────────────────────────────────
    var body: some View {
        ZStack {
            Color.rsmsBackground.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // 1. Logo
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 108, height: 108) // Increased size by ~8%
                    .opacity(logoOpacity)
                    .offset(y: logoOffset)

                Spacer().frame(height: 24) // Logo -> Title

                // 2. Title
                Text("Retail Store\nManagement System")
                    .font(.system(size: 24, weight: .semibold, design: .default))
                    .foregroundColor(.rsmsPrimaryText)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .opacity(titleOpacity)
                    .offset(y: titleOffset)

                Spacer().frame(height: 48) // Title -> Email

                // 3. Form Area
                VStack(spacing: 24) { // Email -> Password is 24pt
                    // Email Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.system(size: 13, weight: .medium, design: .default))
                            .foregroundColor(.rsmsPrimaryText)

                        HStack(spacing: 12) {
                            Image(systemName: "person")
                                .font(.system(size: 15))
                                .foregroundColor(.rsmsTertiaryText)
                                .frame(width: 20)
                            
                            TextField("Enter your email", text: $email)
                                .font(.system(size: 15))
                                .foregroundColor(.rsmsPrimaryText)
                                .autocorrectionDisabled()
                                .textInputAutocapitalization(.never)
                                .focused($focusedField, equals: .email)
                        }
                        .padding(.horizontal, 16)
                        .frame(height: 48) // Reduced height
                        .background(Color.rsmsBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(focusedField == .email ? Color.rsmsAccent : Color.rsmsBorder, lineWidth: 1)
                                .animation(.easeInOut(duration: 0.2), value: focusedField)
                        )
                    }

                    // Password Field
                    VStack(alignment: .leading, spacing: 8) { // Field -> Forgot Password is 8pt
                        Text("Password")
                            .font(.system(size: 13, weight: .medium, design: .default))
                            .foregroundColor(.rsmsPrimaryText)

                        HStack(spacing: 12) {
                            Image(systemName: "lock")
                                .font(.system(size: 15))
                                .foregroundColor(.rsmsTertiaryText)
                                .frame(width: 20)

                            Group {
                                if showPassword {
                                    TextField("Enter your password", text: $password)
                                } else {
                                    SecureField("Enter your password", text: $password)
                                }
                            }
                            .font(.system(size: 15))
                            .foregroundColor(.rsmsPrimaryText)
                            .focused($focusedField, equals: .password)

                            Button {
                                showPassword.toggle()
                            } label: {
                                Image(systemName: showPassword ? "eye.slash" : "eye")
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.rsmsTertiaryText)
                            }
                        }
                        .padding(.horizontal, 16)
                        .frame(height: 48) // Reduced height
                        .background(Color.rsmsBackground)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(focusedField == .password ? Color.rsmsAccent : Color.rsmsBorder, lineWidth: 1)
                                .animation(.easeInOut(duration: 0.2), value: focusedField)
                        )
                        
                        // Forgot Password
                        HStack {
                            Spacer()
                            Button {
                                // Forgot password action
                            } label: {
                                Text("Forgot Password?")
                                    .font(.system(size: 13, weight: .medium, design: .default))
                                    .foregroundColor(.rsmsAccent)
                            }
                        }
                    }
                }
                .padding(.horizontal, 32)
                .opacity(formOpacity)
                .offset(y: formOffset)

                Spacer().frame(height: 40) // Password -> Button

                // 4. Action Button
                Button {
                    // Sign in action
                } label: {
                    Text("Sign In")
                        .font(.system(size: 16, weight: .semibold, design: .default))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.rsmsAccent)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .shadow(color: Color.rsmsShadowMedium, radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal, 32)
                .opacity(buttonOpacity)
                .offset(y: buttonOffset)

                Spacer()
                Spacer()

                // 5. Footer
                HStack(spacing: 6) {
                    Image(systemName: "lock.shield")
                        .font(.system(size: 12))
                    Text("Secure enterprise access")
                        .font(.system(size: 12, weight: .regular, design: .default))
                }
                .foregroundColor(.rsmsSecondaryText)
                .opacity(0.55) // Reduced visual emphasis
                .padding(.bottom, 24)
                .opacity(footerOpacity)
                .offset(y: footerOffset)
            }
        }
        .onAppear { runEntryAnimation() }
        .onTapGesture {
            // Dismiss keyboard when tapping outside
            focusedField = nil
        }
    }

    // ─── Animations ───────────────────────────────────────────────────────────
    private func runEntryAnimation() {
        let duration = 0.25
        let delay = 0.05
        
        withAnimation(.easeOut(duration: duration)) {
            logoOpacity = 1.0
            logoOffset = 0
        }
        
        withAnimation(.easeOut(duration: duration).delay(delay * 1)) {
            titleOpacity = 1.0
            titleOffset = 0
        }
        
        withAnimation(.easeOut(duration: duration).delay(delay * 2)) {
            formOpacity = 1.0
            formOffset = 0
        }
        
        withAnimation(.easeOut(duration: duration).delay(delay * 3)) {
            buttonOpacity = 1.0
            buttonOffset = 0
        }
        
        withAnimation(.easeOut(duration: duration).delay(delay * 4)) {
            footerOpacity = 1.0
            footerOffset = 0
        }
    }
}

#Preview {
    LoginView()
}
