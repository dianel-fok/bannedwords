import SwiftUI

struct VoiceRoomLobbyView: View {
    var body: some View {
        ZStack {
            AppColors.backgroundDark.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    TopBarView()

                    TabsView()

                    BannerCarouselView(items: MockData.bannerItems)
                        .padding(.top, 12)

                    Text("Recommended Rooms")
                        .font(AppFonts.display(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal)
                        .padding(.top, 16)
                        .padding(.bottom, 8)

                    RoomListView(rooms: MockData.recommendedRooms)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
    }
}

// MARK: - Subviews

private struct TopBarView: View {
    var body: some View {
        HStack(spacing: 16) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(AppColors.primary)
                Text("Search Room or User ID")
                    .font(AppFonts.display(size: 14))
                    .foregroundColor(AppColors.textWhite60)
                Spacer()
            }
            .padding(10)
            .background(AppColors.white10)
            .cornerRadius(.infinity)

            Button(action: {}) {
                HStack(spacing: 4) {
                    Image(systemName: "plus")
                    Text("Create")
                }
                .font(AppFonts.display(size: 14, weight: .bold))
                .foregroundColor(AppColors.backgroundDark)
                .padding(.horizontal, 16)
                .frame(height: 40)
                .background(AppColors.primary)
                .cornerRadius(.infinity)
            }
        }
        .padding()
        .padding(.top, 50) // Safe area padding
        .background(AppColors.backgroundDark)
    }
}

private struct TabsView: View {
    let tabs = ["Recommended", "Popular", "Following", "Gaming"]
    @State private var selectedTab = "Recommended"

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 24) {
                ForEach(tabs, id: \.self) { tab in
                    VStack(spacing: 12) {
                        Text(tab)
                            .font(AppFonts.display(size: 16, weight: .bold))
                            .foregroundColor(selectedTab == tab ? AppColors.primary : AppColors.textWhite60)

                        if selectedTab == tab {
                            Rectangle()
                                .frame(height: 3)
                                .foregroundColor(AppColors.primary)
                        } else {
                            Rectangle()
                                .frame(height: 3)
                                .foregroundColor(.clear)
                        }
                    }
                    .onTapGesture {
                        selectedTab = tab
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.bottom, 8)
    }
}

private struct BannerCarouselView: View {
    let items: [BannerItem]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(items) { item in
                    BannerCardView(item: item)
                }
            }
            .padding(.horizontal)
        }
    }
}

private struct BannerCardView: View {
    let item: BannerItem

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(item.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 280, height: 140)
                .overlay(
                    LinearGradient(
                        gradient: Gradient(colors: [.clear, .black.opacity(0.6)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )

            VStack(alignment: .leading) {
                Text(item.title)
                    .font(AppFonts.display(size: 18, weight: .bold))
                    .foregroundColor(.white)
                Text(item.subtitle)
                    .font(AppFonts.display(size: 14))
                    .foregroundColor(AppColors.textWhite80)
            }
            .padding()
        }
        .frame(width: 280, height: 140)
        .cornerRadius(16)
    }
}

private struct RoomListView: View {
    let rooms: [Room]

    var body: some View {
        VStack(spacing: 16) {
            ForEach(rooms) { room in
                RoomCardView(room: room)
            }
        }
        .padding(.horizontal)
        .padding(.bottom, 100) // For bottom nav bar
    }
}

private struct RoomCardView: View {
    let room: Room

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Image(room.coverImageName)
                    .resizable()
                    .frame(width: 96, height: 96)
                    .cornerRadius(12)

                VStack(alignment: .leading, spacing: 6) {
                    Text(room.category)
                        .font(AppFonts.display(size: 12, weight: .medium))
                        .foregroundColor(Color(hex: room.categoryColor))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color(hex: room.categoryColor).opacity(0.2))
                        .cornerRadius(.infinity)

                    Text(room.title)
                        .font(AppFonts.display(size: 18, weight: .bold))
                        .foregroundColor(.white)

                    Text(room.description)
                        .font(AppFonts.display(size: 14))
                        .foregroundColor(AppColors.textWhite60)

                    HStack(spacing: 4) {
                        Image(systemName: "person.2.fill")
                        Text("\(room.onlineCount) online")
                        if room.isLocked {
                            Image(systemName: "lock.fill")
                                .foregroundColor(AppColors.primary)
                                .padding(.leading, 8)
                        }
                    }
                    .font(AppFonts.display(size: 12))
                    .foregroundColor(AppColors.textWhite60)
                }
            }

            HStack {
                // Avatar Stack
                HStack(spacing: -8) {
                    ForEach(room.hostAvatars, id: \.self) { avatar in
                        Image(avatar)
                            .resizable()
                            .frame(width: 24, height: 24)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(AppColors.backgroundDark, lineWidth: 2))
                    }
                }

                Spacer()

                Button(action: {}) {
                    Text("Join")
                        .font(AppFonts.display(size: 14, weight: .bold))
                        .foregroundColor(AppColors.backgroundDark)
                        .padding(.horizontal, 24)
                        .frame(height: 36)
                        .background(AppColors.primary)
                        .cornerRadius(.infinity)
                }
            }
        }
        .padding()
        .background(AppColors.white10)
        .cornerRadius(16)
    }
}

// MARK: - Previews
struct VoiceRoomLobbyView_Previews: PreviewProvider {
    static var previews: some View {
        VoiceRoomLobbyView()
    }
}
