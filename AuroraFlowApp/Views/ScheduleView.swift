import SwiftUI

struct ScheduleView: View {
    @EnvironmentObject var viewModel: DashboardViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Flow Planı")
                .font(.largeTitle.bold())
                .foregroundStyle(.white)
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    ForEach(viewModel.sessions.indices, id: \.self) { index in
                        GlassmorphismCard(cornerRadius: 28, opacity: 0.4) {
                            HStack {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(viewModel.sessions[index].title)
                                        .foregroundStyle(.white)
                                        .font(.headline)
                                    Text(viewModel.sessions[index].subtitle)
                                        .foregroundStyle(.white.opacity(0.7))
                                        .font(.subheadline)
                                }
                                Spacer()
                                Text("\(8 + index * 2):00")
                                    .foregroundStyle(.white.opacity(0.8))
                            }
                        }
                    }
                }
            }
            Spacer()
        }
        .padding(24)
        .background(Color.black.gradient.ignoresSafeArea())
    }
}

#Preview {
    ScheduleView()
        .environmentObject(DashboardViewModel(dataService: MockDataService()))
}
