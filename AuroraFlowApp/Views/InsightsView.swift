import SwiftUI

struct InsightsView: View {
    @EnvironmentObject var viewModel: DashboardViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 28) {
                Text("Aurora Insights")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                insightCard(title: "Duygu Spektrumu", description: "Haftanın %62'sinde pozitif dalgalar yakalandı.", value: "+12%", gradient: [Color.pink, Color.purple])
                insightCard(title: "Fokus Süresi", description: "Derin çalışma bloklarının ortalaması 47 dk'ya çıktı.", value: "47 dk", gradient: [Color.blue, Color.cyan])
                insightCard(title: "Uyku Ritmi", description: "Uykuya dalma süren 8 dk kısaldı.", value: "-8 dk", gradient: [Color.indigo, Color.black])
            }
            .padding(24)
        }
        .background(Color(red: 0.05, green: 0.06, blue: 0.12).ignoresSafeArea())
    }

    private func insightCard(title: String, description: String, value: String, gradient: [Color]) -> some View {
        GlassmorphismCard(cornerRadius: 32, opacity: 0.4) {
            VStack(alignment: .leading, spacing: 12) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))
                Text(value)
                    .font(.title.bold())
                    .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(
                LinearGradient(colors: gradient, startPoint: .topLeading, endPoint: .bottomTrailing)
                    .opacity(0.35)
                    .blur(radius: 30)
            )
            .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
        }
    }
}

#Preview {
    InsightsView()
        .environmentObject(DashboardViewModel(dataService: MockDataService()))
}
