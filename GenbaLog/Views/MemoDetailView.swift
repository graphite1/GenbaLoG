import SwiftUI

struct MemoDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: AudioMemoStore

    @State private var draft: AudioMemo

    init(memo: AudioMemo) {
        _draft = State(initialValue: memo)
    }

    var body: some View {
        Form {
            Section("内容") {
                TextEditor(text: $draft.text)
                    .frame(minHeight: 180)
            }

            Section("タグ") {
                Picker("タグ", selection: $draft.tag) {
                    ForEach(MemoTag.allCases) { tag in
                        Text(tag.rawValue).tag(tag)
                    }
                }
            }

            Section("ステータス") {
                Picker("ステータス", selection: $draft.status) {
                    ForEach(MemoStatus.allCases) { status in
                        Text(status.rawValue).tag(status)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("作成日時") {
                Text(draft.createdAt.formatted(date: .complete, time: .shortened))
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("メモ詳細")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("保存") {
                    draft.text = draft.text.trimmingCharacters(in: .whitespacesAndNewlines)
                    store.updateMemo(draft)
                    dismiss()
                }
                .disabled(draft.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
    }
}
