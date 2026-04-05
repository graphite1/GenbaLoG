import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: AudioMemoStore
    @EnvironmentObject private var coordinator: AppCoordinator

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                summaryCard(
                    title: "今日のメモ件数",
                    value: "\(store.todayCount)件",
                    color: .indigo
                )

                summaryCard(
                    title: "未対応件数",
                    value: "\(store.pendingCount)件",
                    color: .orange
                )

                Button {
                    coordinator.presentRecorder(startImmediately: true)
                } label: {
                    VStack(spacing: 12) {
                        Image(systemName: "mic.circle.fill")
                            .font(.system(size: 88))
                        Text("音声メモを開始")
                            .font(.title3.weight(.bold))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 32)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)

                Spacer()
            }
            .padding()
            .navigationTitle("GENBA LOG")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("新規メモ") {
                        coordinator.presentRecorder(startImmediately: false)
                    }
                }
            }
        }
    }

    private func summaryCard(title: String, value: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.system(size: 32, weight: .bold))
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
