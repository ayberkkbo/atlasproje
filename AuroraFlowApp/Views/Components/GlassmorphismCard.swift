import SwiftUI

struct GlassmorphismCard<Content: View>: View {
    var cornerRadius: CGFloat = 24
    var opacity: CGFloat = 0.35
    @ViewBuilder var content: Content

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(.ultraThinMaterial.opacity(opacity))
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
            content
                .padding(20)
        }
    }
}

#Preview {
    GlassmorphismCard {
        Text("Aurora Flow")
            .foregroundStyle(.white)
    }
    .padding()
    .background(Color.black)
}
