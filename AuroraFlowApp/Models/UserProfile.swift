import Foundation

struct UserProfile: Identifiable {
    let id = UUID()
    let name: String
    let location: String
    let avatar: String
    let badges: [String]
    let weeklyFocusMinutes: Int
    let streakDays: Int

    static let placeholder = UserProfile(
        name: "Elena Kaya",
        location: "Istanbul",
        avatar: "person.crop.circle.fill",
        badges: ["Mindful", "Dreamer", "Night Owl"],
        weeklyFocusMinutes: 212,
        streakDays: 12
    )
}
