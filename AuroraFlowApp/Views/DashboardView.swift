import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var viewModel: DashboardViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {
                heroSection
                sessionCarousel
                moodSection
                Spacer(minLength: 60)
            }
            .padding(.horizontal, 20)
            .padding(.top, 60)
        }
        .background(
            LinearGradient(colors: [Color(red: 0.06, green: 0.08, blue: 0.18), Color.black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        )
    }

    private var heroSection: some View {
        GlassmorphismCard(cornerRadius: 36, opacity: 0.45) {
            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Selam, \(viewModel.profile.name)")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(.white)
                        Text("Bugünün ritmini yakala")
                            .foregroundStyle(.white.opacity(0.7))
                            .font(.subheadline)
                    }
                    Spacer()
                    GradientButton(title: "Akışa Gir") {
                        viewModel.refresh()
                    }
                    .scaleEffect(0.9)
                }

                HStack(spacing: 20) {
                    statBlock(title: "Fokus", value: "\(viewModel.profile.weeklyFocusMinutes) dk")
                    Divider()
                        .background(Color.white.opacity(0.2))
                    statBlock(title: "Seri", value: "\(viewModel.profile.streakDays) gün")
                }
            }
        }
    }

    private func statBlock(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased())
                .font(.caption)
                .foregroundStyle(.white.opacity(0.5))
            Text(value)
                .font(.title3.weight(.bold))
                .foregroundStyle(.white)
        }
    }

    private var sessionCarousel: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Bugünkü Reçeten")
                    .font(.headline)
                    .foregroundStyle(.white)
                Spacer()
                Button(action: viewModel.refresh) {
                    Image(systemName: "arrow.clockwise")
                        .foregroundStyle(.white.opacity(0.7))
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(viewModel.sessions) { session in
                        sessionCard(session)
                    }
                }
            }
        }
    }

    private func sessionCard(_ session: WellnessSession) -> some View {
        GlassmorphismCard(cornerRadius: 28, opacity: 0.35) {
            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    Image(systemName: session.type.icon)
                        .font(.title2)
                        .foregroundStyle(.white)
                    Spacer()
                    Text("\(session.duration) dk")
                        .foregroundStyle(.white.opacity(0.7))
                        .font(.caption)
                }
                Text(session.title)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.white)
                Text(session.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.65))
                if session.isLive {
                    Text("CANLI")
                        .font(.caption.bold())
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.red.opacity(0.8))
                        .cornerRadius(16)
                }
            }
            .frame(width: 220, alignment: .leading)
        }
    }

    private var moodSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Duygu Halkası")
                .font(.headline)
                .foregroundStyle(.white)
            HStack(alignment: .center, spacing: 24) {
                if let featured = viewModel.featuredMood() {
                    MoodRingView(mood: featured.mood)
                }
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(viewModel.moodLogs.prefix(3)) { log in
                        HStack {
                            Circle()
                                .fill(Color(hex: log.mood.colorHex))
                                .frame(width: 12, height: 12)
                            VStack(alignment: .leading) {
                                Text(log.mood.rawValue)
                                    .foregroundStyle(.white)
                                Text(log.note)
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.6))
                                    .lineLimit(2)
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    DashboardView()
        .environmentObject(DashboardViewModel(dataService: MockDataService()))
}
