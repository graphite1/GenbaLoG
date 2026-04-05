import AppIntents

struct StartRecordingIntent: AppIntent {
    static var title: LocalizedStringResource = "録音開始"
    static var description = IntentDescription("GENBA LOG を起動して録音をすぐ開始します。")
    static var openAppWhenRun = true

    func perform() async throws -> some IntentResult & ProvidesDialog {
        SharedLaunchAction.requestStartRecording()
        return .result(dialog: "録音を開始します。")
    }
}

struct GenbaLogShortcutsProvider: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        [
            AppShortcut(
                intent: StartRecordingIntent(),
                phrases: [
                    "\(.applicationName)で録音開始",
                    "\(.applicationName)で現場メモを録音",
                    "\(.applicationName)で音声メモを開始"
                ],
                shortTitle: "録音開始",
                systemImageName: "mic.circle.fill"
            )
        ]
    }
}
