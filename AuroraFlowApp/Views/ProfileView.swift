import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var viewModel: DashboardViewModel

    var body: some View {
        VStack(spacing: 24) {
            GlassmorphismCard(cornerRadius: 34, opacity: 0.4) {
                VStack(spacing: 12) {
                    Image(systemName: viewModel.profile.avatar)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .foregroundStyle(.white)
                    Text(viewModel.profile.name)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                    Text(viewModel.profile.location)
                        .foregroundStyle(.white.opacity(0.6))
                }
            }

            VStack(alignment: .leading, spacing: 12) {
                Text("Rozetler")
                    .font(.headline)
                    .foregroundStyle(.white)
                HStack {
                    ForEach(viewModel.profile.badges, id: \.self) { badge in
                        Text(badge)
                            .font(.caption)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(18)
                    }
                }
            }

            Spacer()
        }
        .padding(30)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.gradient.ignoresSafeArea())
    }
}

#Preview {
    ProfileView()
        .environmentObject(DashboardViewModel(dataService: MockDataService()))
}
