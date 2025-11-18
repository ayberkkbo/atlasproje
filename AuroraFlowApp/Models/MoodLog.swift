import Foundation

struct MoodLog: Identifiable {
    enum Mood: String, CaseIterable {
        case radiant = "Parlak"
        case calm = "Sakin"
        case focused = "Odaklı"
        case tired = "Yorgun"
        case dreamy = "Hayalperest"

        var colorHex: String {
            switch self {
            case .radiant: return "#FFD166"
            case .calm: return "#81E6D9"
            case .focused: return "#B794F4"
            case .tired: return "#90A4AE"
            case .dreamy: return "#F6AE2D"
            }
        }
    }

    let id = UUID()
    let date: Date
    let mood: Mood
    let note: String
}
