import SwiftUI

@main
struct GenbaLogApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var store = AudioMemoStore()
    @StateObject private var coordinator = AppCoordinator()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(store)
                .environmentObject(coordinator)
                .onAppear {
                    coordinator.handlePendingStartRecordingRequest()
                }
                .onOpenURL { url in
                    if url.host == "record" {
                        coordinator.presentRecorder(startImmediately: true)
                    }
                }
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                coordinator.handlePendingStartRecordingRequest()
            }
        }
    }
}
