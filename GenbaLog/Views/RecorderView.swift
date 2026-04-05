import SwiftUI

struct RecorderView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: AudioMemoStore
    @EnvironmentObject private var coordinator: AppCoordinator
    @StateObject private var viewModel = RecorderViewModel()
    @State private var didTriggerImmediateStart = false

    let startImmediately: Bool

    var body: some View {
        NavigationStack {
            Form {
                Section("録音") {
                    Button {
                        Task {
                            if viewModel.isRecording {
                                viewModel.stopRecording()
                            } else {
                                await viewModel.startRecording()
                            }
                        }
                    } label: {
                        HStack {
                            Image(systemName: viewModel.isRecording ? "stop.circle.fill" : "mic.circle.fill")
                            Text(viewModel.isRecording ? "録音停止" : "録音開始")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .foregroundStyle(viewModel.isRecording ? .red : .accent)

                    if !viewModel.transcript.isEmpty {
                        Text(viewModel.transcript)
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }
                }

                Section("メモ内容") {
                    TextEditor(text: $viewModel.editableText)
                        .frame(minHeight: 160)
                }

                Section("タグ") {
                    Picker("タグ", selection: $viewModel.selectedTag) {
                        ForEach(MemoTag.allCases) { tag in
                            Text(tag.rawValue).tag(tag)
                        }
                    }
                    .pickerStyle(.menu)
                }

                if let errorMessage = viewModel.errorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("音声入力")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("閉じる") {
                        viewModel.stopRecording()
                        dismiss()
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button("保存") {
                        if viewModel.saveMemo(to: store) {
                            dismiss()
                        }
                    }
                }
            }
            .onAppear {
                coordinator.recorderDidAppear()
            }
            .task(id: startImmediately) {
                if startImmediately && !didTriggerImmediateStart && !viewModel.isRecording {
                    didTriggerImmediateStart = true
                    await viewModel.startRecording()
                }
            }
            .onDisappear {
                viewModel.stopRecording()
            }
        }
    }
}
