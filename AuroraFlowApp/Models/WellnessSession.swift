import Foundation

struct WellnessSession: Identifiable {
    enum SessionType: String, CaseIterable {
        case breath = "Nefes"
        case focus = "Fokus"
        case sleep = "Uyku"
        case movement = "Hareket"

        var icon: String {
            switch self {
            case .breath: return "wind"
            case .focus: return "circle.hexagongrid"
            case .sleep: return "moon.zzz"
            case .movement: return "figure.walk"
            }
        }

        var gradient: [String] {
            switch self {
            case .breath: return ["#67B5FF", "#C4E0FF"]
            case .focus: return ["#C850C0", "#4158D0"]
            case .sleep: return ["#2E335A", "#1C1B33"]
            case .movement: return ["#0BAB64", "#3BB78F"]
            }
        }
    }

    let id = UUID()
    let title: String
    let duration: Int
    let type: SessionType
    let subtitle: String
    let isLive: Bool
}
