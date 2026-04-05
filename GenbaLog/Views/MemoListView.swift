import SwiftUI

struct MemoListView: View {
    @EnvironmentObject private var store: AudioMemoStore
    @State private var selectedTag: MemoTag?

    private var memos: [AudioMemo] {
        store.filteredMemos(tag: selectedTag)
    }

    var body: some View {
        NavigationStack {
            VStack {
                Picker("タグ絞り込み", selection: $selectedTag) {
                    Text("すべて").tag(MemoTag?.none)
                    ForEach(MemoTag.allCases) { tag in
                        Text(tag.rawValue).tag(Optional(tag))
                    }
                }
                .pickerStyle(.menu)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal)

                List(memos) { memo in
                    NavigationLink {
                        MemoDetailView(memo: memo)
                    } label: {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(memo.tag.rawValue)
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(.secondary)
                                Spacer()
                                StatusBadge(status: memo.status)
                            }

                            Text(memo.text)
                                .lineLimit(3)

                            Text(memo.createdAt.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("メモ一覧")
        }
    }
}
