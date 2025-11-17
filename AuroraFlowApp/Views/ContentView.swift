import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: DashboardViewModel
    @State private var selectedTab: Tab = .dashboard

    enum Tab: String, CaseIterable, Identifiable {
        case dashboard = "Dashboard"
        case schedule = "Plan"
        case insights = "Insight"
        case profile = "Profil"

        var systemImage: String {
            switch self {
            case .dashboard: return "sparkles"
            case .schedule: return "calendar"
            case .insights: return "chart.bar.xaxis"
            case .profile: return "person.crop.circle"
            }
        }

        var id: String { rawValue }
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                DashboardView()
                    .tag(Tab.dashboard)
                ScheduleView()
                    .tag(Tab.schedule)
                InsightsView()
                    .tag(Tab.insights)
                ProfileView()
                    .tag(Tab.profile)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            GlassmorphismCard(cornerRadius: 28, opacity: 0.55) {
                HStack(spacing: 24) {
                    ForEach(Tab.allCases) { tab in
                        VStack(spacing: 6) {
                            Image(systemName: tab.systemImage)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(selectedTab == tab ? Color.white : Color.white.opacity(0.55))
                            Text(tab.rawValue)
                                .font(.caption2)
                                .foregroundStyle(selectedTab == tab ? Color.white : Color.white.opacity(0.6))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                selectedTab = tab
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 20)
        }
        .background(LinearGradient(colors: [.black, Color(red: 0.03, green: 0.05, blue: 0.15)], startPoint: .topLeading, endPoint: .bottomTrailing)
            .ignoresSafeArea())
    }
}

#Preview {
    ContentView()
        .environmentObject(DashboardViewModel(dataService: MockDataService()))
}
