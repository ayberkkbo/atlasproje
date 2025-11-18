import SwiftUI

struct GradientButton: View {
    var title: String
    var icon: String = "arrow.right"
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Text(title)
                    .font(.headline)
                Image(systemName: icon)
                    .font(.body.weight(.semibold))
            }
            .foregroundStyle(.white)
            .padding(.vertical, 12)
            .padding(.horizontal, 20)
            .background(
                LinearGradient(colors: [Color.purple, Color.blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .cornerRadius(22)
                    .shadow(color: Color.purple.opacity(0.4), radius: 12, x: 0, y: 8)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    GradientButton(title: "Başla", action: {})
        .padding()
        .background(Color.black)
}
