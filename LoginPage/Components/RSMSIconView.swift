
import SwiftUI

struct RSMSIconView: View {
    var size: CGFloat = 56

    var body: some View {
        ZStack {
           
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Color(hex: "#C4884E"), Color(hex: "#8C5E32")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size, height: size)
                .shadow(color: Color.rsmsAccent.opacity(0.35), radius: 10, x: 0, y: 5)

            // Store building silhouette
            Image(systemName: "storefront.fill")
                .font(.system(size: size * 0.42, weight: .medium))
                .foregroundColor(.white)
        }
    }
}

#Preview {
    RSMSIconView(size: 64)
        .padding()
        .background(Color.rsmsBackground)
}
