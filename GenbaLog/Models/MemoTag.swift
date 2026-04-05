import Foundation

enum MemoTag: String, CaseIterable, Codable, Identifiable {
    case instruction = "指示"
    case confirm = "要確認"
    case dailyReport = "日報"
    case material = "材料"
    case trouble = "トラブル"

    var id: String { rawValue }
}
