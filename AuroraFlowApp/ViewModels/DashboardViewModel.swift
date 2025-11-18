import Foundation
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {
    @Published private(set) var profile: UserProfile
    @Published private(set) var sessions: [WellnessSession]
    @Published private(set) var moodLogs: [MoodLog]

    private let dataService: MockDataService
    private var timer: AnyCancellable?

    init(dataService: MockDataService) {
        self.dataService = dataService
        self.profile = dataService.loadProfile()
        self.sessions = dataService.loadTodaySessions()
        self.moodLogs = dataService.loadMoodLogs()
        scheduleMoodPulse()
    }

    func refresh() {
        sessions = dataService.loadTodaySessions().shuffled()
        moodLogs = dataService.loadMoodLogs().shuffled()
    }

    func featuredMood() -> MoodLog? {
        moodLogs.sorted { $0.date > $1.date }.first
    }

    private func scheduleMoodPulse() {
        timer = Timer.publish(every: 15, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self else { return }
                self.moodLogs.shuffle()
            }
    }
}
