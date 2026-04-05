import SwiftUI

struct RootTabView: View {
    @EnvironmentObject private var coordinator: AppCoordinator

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("ホーム", systemImage: "house")
                }

            MemoListView()
                .tabItem {
                    Label("一覧", systemImage: "list.bullet.rectangle")
                }
        }
        .sheet(isPresented: $coordinator.isRecorderPresented, onDismiss: {
            coordinator.recorderDidDismiss()
        }) {
            RecorderView(startImmediately: coordinator.shouldStartRecordingImmediately)
        }
    }
}
