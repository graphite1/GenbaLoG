import Foundation

@MainActor
final class AudioMemoStore: ObservableObject {
    @Published private(set) var memos: [AudioMemo] = []

    private let storageKey = "audioMemos"
    private let defaults = UserDefaults.standard
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init() {
        load()
    }

    var todayCount: Int {
        let calendar = Calendar.current
        return memos.filter { calendar.isDateInToday($0.createdAt) }.count
    }

    var pendingCount: Int {
        memos.filter { $0.status == .pending }.count
    }

    func addMemo(text: String, tag: MemoTag) {
        let memo = AudioMemo(text: text, tag: tag)
        memos.insert(memo, at: 0)
        save()
    }

    func updateMemo(_ memo: AudioMemo) {
        guard let index = memos.firstIndex(where: { $0.id == memo.id }) else { return }
        memos[index] = memo
        memos.sort { $0.createdAt > $1.createdAt }
        save()
    }

    func filteredMemos(tag: MemoTag?) -> [AudioMemo] {
        let base = memos.sorted { $0.createdAt > $1.createdAt }
        guard let tag else { return base }
        return base.filter { $0.tag == tag }
    }

    private func load() {
        guard let data = defaults.data(forKey: storageKey) else { return }

        do {
            memos = try decoder.decode([AudioMemo].self, from: data)
            memos.sort { $0.createdAt > $1.createdAt }
        } catch {
            memos = []
        }
    }

    private func save() {
        do {
            let data = try encoder.encode(memos)
            defaults.set(data, forKey: storageKey)
        } catch {
            assertionFailure("Failed to save memos: \(error)")
        }
    }
}
