import SwiftUI

struct MainTabView: View {
    init() {
        // Customize the tab bar appearance
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(AppColors.backgroundDark).withAlphaComponent(0.8)

        // Set unselected item color
        appearance.stackedLayoutAppearance.normal.iconColor = UIColor(AppColors.textWhite60)
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor(AppColors.textWhite60)]

        // Set selected item color
        appearance.stackedLayoutAppearance.selected.iconColor = UIColor(AppColors.primary)
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(AppColors.primary)]

        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView {
            VoiceRoomLobbyView()
                .tabItem {
                    Label("Rooms", systemImage: "house.fill")
                }

            GamesHomeView()
                .tabItem {
                    Label("Games", systemImage: "gamecontroller.fill")
                }

            MessagesView()
                .tabItem {
                    Label("Messages", systemImage: "message.fill")
                }

            UserProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .accentColor(AppColors.primary) // This sets the tint color for selected items
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}
