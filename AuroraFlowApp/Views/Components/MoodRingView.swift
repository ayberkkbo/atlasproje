import SwiftUI

struct MoodRingView: View {
    var mood: MoodLog.Mood
    var lineWidth: CGFloat = 14

    private var gradient: AngularGradient {
        AngularGradient(colors: [Color(hex: mood.colorHex), .white.opacity(0.9)], center: .center)
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.08), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: 0.78)
                .stroke(gradient, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
            VStack(spacing: 4) {
                Image(systemName: "sun.max.fill")
                    .foregroundStyle(Color(hex: mood.colorHex))
                Text(mood.rawValue)
                    .font(.caption)
                    .foregroundStyle(.white)
            }
        }
        .frame(width: 120, height: 120)
    }
}

#Preview {
    MoodRingView(mood: .radiant)
        .padding()
        .background(Color.black)
}
