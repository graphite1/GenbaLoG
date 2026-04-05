import Foundation

@MainActor
final class AppCoordinator: ObservableObject {
    @Published var isRecorderPresented = false
    @Published var shouldStartRecordingImmediately = false

    func presentRecorder(startImmediately: Bool = false) {
        if isRecorderPresented {
            shouldStartRecordingImmediately = shouldStartRecordingImmediately || startImmediately
            return
        }

        shouldStartRecordingImmediately = startImmediately
        isRecorderPresented = true
    }

    func handlePendingStartRecordingRequest() {
        if SharedLaunchAction.consumeStartRecordingRequest() {
            presentRecorder(startImmediately: true)
        }
    }

    func recorderDidAppear() {
        shouldStartRecordingImmediately = false
    }

    func recorderDidDismiss() {
        isRecorderPresented = false
        shouldStartRecordingImmediately = false
    }

    func resetRecorderLaunchState() {
        shouldStartRecordingImmediately = false
    }
}
