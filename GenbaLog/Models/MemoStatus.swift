import Foundation

enum MemoStatus: String, CaseIterable, Codable, Identifiable {
    case pending = "未対応"
    case inProgress = "対応中"
    case completed = "完了"

    var id: String { rawValue }
}
