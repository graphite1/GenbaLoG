import Foundation

enum SharedLaunchAction {
    // TODO: Replace this with the real App Group ID configured in Signing & Capabilities.
    // The iOS app target and the App Intents extension must use the same App Group.
    private static let appGroupID = "group.com.example.genbalog"
    private static let startRecordingKey = "pendingStartRecording"

    private static var defaults: UserDefaults? {
        UserDefaults(suiteName: appGroupID)
    }

    static func requestStartRecording() {
        guard let defaults else {
            assertionFailure("App Group is not configured correctly. Update SharedLaunchAction.appGroupID to the real group identifier.")
            return
        }

        defaults.set(true, forKey: startRecordingKey)
    }

    static func consumeStartRecordingRequest() -> Bool {
        guard let defaults else {
            assertionFailure("App Group is not configured correctly. Update SharedLaunchAction.appGroupID to the real group identifier.")
            return false
        }

        let shouldStart = defaults.bool(forKey: startRecordingKey)
        if shouldStart {
            defaults.set(false, forKey: startRecordingKey)
        }
        return shouldStart
    }
}
