import SwiftUI

@main
struct AuroraFlowAppApp: App {
    private let dataService = MockDataService()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(DashboardViewModel(dataService: dataService))
        }
    }
}
