import Foundation

@MainActor
final class RecorderViewModel: ObservableObject {
    @Published var transcript = ""
    @Published var editableText = ""
    @Published var selectedTag: MemoTag = .instruction
    @Published var isRecording = false
    @Published var errorMessage: String?

    private let speechService = SpeechRecognizerService()

    func startRecording() async {
        guard !isRecording else { return }

        errorMessage = nil

        let granted = await speechService.requestPermissions()
        guard granted else {
            errorMessage = "マイクまたは音声認識の権限がありません。"
            return
        }

        do {
            try speechService.startRecognition { [weak self] text in
                Task { @MainActor in
                    self?.transcript = text
                    self?.editableText = text
                }
            }
            isRecording = true
        } catch {
            errorMessage = error.localizedDescription
            isRecording = false
        }
    }

    func stopRecording() {
        speechService.stopRecognition()
        isRecording = false
    }

    func saveMemo(to store: AudioMemoStore) -> Bool {
        let trimmed = editableText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            errorMessage = "メモ内容を入力してください。"
            return false
        }

        store.addMemo(text: trimmed, tag: selectedTag)
        resetDraft()
        return true
    }

    func resetDraft() {
        transcript = ""
        editableText = ""
        selectedTag = .instruction
        errorMessage = nil
        stopRecording()
    }
}
