import Foundation

final class MockDataService {
    func loadProfile() -> UserProfile {
        .placeholder
    }

    func loadTodaySessions() -> [WellnessSession] {
        [
            WellnessSession(title: "Derin Nefes", duration: 8, type: .breath, subtitle: "Anında rahatlama", isLive: false),
            WellnessSession(title: "Aurora Fokus", duration: 15, type: .focus, subtitle: "Beta dalgaları ile flow", isLive: true),
            WellnessSession(title: "Gece Dalgaları", duration: 22, type: .sleep, subtitle: "Uykuya hazırlık", isLive: false),
            WellnessSession(title: "Neon Mobilite", duration: 12, type: .movement, subtitle: "Enerjini yükselt", isLive: false)
        ]
    }

    func loadMoodLogs() -> [MoodLog] {
        [
            MoodLog(date: Date().addingTimeInterval(-3600), mood: .radiant, note: "Yeni proje beni heyecanlandırdı."),
            MoodLog(date: Date().addingTimeInterval(-7200), mood: .focused, note: "Derin çalışma sırasında harika fikirler geldi."),
            MoodLog(date: Date().addingTimeInterval(-10800), mood: .calm, note: "Sabah nefes pratiği zihnimi yumuşattı."),
            MoodLog(date: Date().addingTimeInterval(-172800), mood: .dreamy, note: "Gece yürüyüşü sonrası ilham doluyum."),
            MoodLog(date: Date().addingTimeInterval(-259200), mood: .tired, note: "Fazla ekran süresi biraz yordu.")
        ]
    }
}
