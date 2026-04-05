import Foundation

struct AudioMemo: Identifiable, Codable, Equatable {
    let id: UUID
    let createdAt: Date
    var text: String
    var tag: MemoTag
    var status: MemoStatus

    init(
        id: UUID = UUID(),
        createdAt: Date = Date(),
        text: String,
        tag: MemoTag,
        status: MemoStatus = .pending
    ) {
        self.id = id
        self.createdAt = createdAt
        self.text = text
        self.tag = tag
        self.status = status
    }
}
