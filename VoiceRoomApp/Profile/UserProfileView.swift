import SwiftUI

struct UserProfileView: View {
    let user = MockData.userProfile
    let gridItems = MockData.profileGridItems

    var body: some View {
        ZStack {
            AppColors.backgroundDark.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {
                    TopBar()
                    ProfileHeader(user: user)
                    StatsView(user: user)
                    VIPBanner(level: user.nobleLevel)
                    GridSection(items: gridItems)
                }
                .padding(.bottom, 100) // For bottom nav bar
            }
            .ignoresSafeArea(edges: .top)
        }
    }
}

// MARK: - Subviews

private struct TopBar: View {
    var body: some View {
        HStack {
            Spacer()
            Button(action: {}) {
                Image(systemName: "square.and.arrow.up")
                    .font(.title2)
                    .foregroundColor(.white)
            }
        }
        .padding()
        .padding(.top, 50) // Safe area
    }
}

private struct ProfileHeader: View {
    let user: User

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 16) {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 96, height: 96)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(AppColors.primary, lineWidth: 2))

                VStack(alignment: .leading, spacing: 6) {
                    Text(user.name)
                        .font(AppFonts.display(size: 22, weight: .bold))
                        .foregroundColor(.white)
                    Text("ID: \(user.id)")
                        .font(AppFonts.display(size: 16))
                        .foregroundColor(Color.gray)
                    HStack {
                        Image(systemName: "star.fill")
                        Text("Level \(user.level)")
                    }
                    .font(AppFonts.display(size: 12, weight: .bold))
                    .foregroundColor(AppColors.primary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(AppColors.primary.opacity(0.2))
                    .cornerRadius(.infinity)
                }
            }

            Button(action: {}) {
                Text("Edit Profile")
                    .font(AppFonts.display(size: 14, weight: .bold))
                    .foregroundColor(AppColors.primary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 40)
                    .background(AppColors.primary.opacity(0.2))
                    .cornerRadius(.infinity)
            }

            Text(user.location)
                .font(AppFonts.display(size: 14))
                .foregroundColor(Color.gray)
        }
        .padding(.horizontal)
    }
}

private struct StatsView: View {
    let user: User

    var body: some View {
        HStack(spacing: 12) {
            StatBlock(value: "\(user.following)", label: "Following")
            StatBlock(value: user.followers, label: "Followers")
            StatBlock(value: user.likes, label: "Likes")
        }
        .padding(.horizontal)
    }
}

private struct StatBlock: View {
    let value: String
    let label: String

    var body: some View {
        VStack {
            Text(value)
                .font(AppFonts.display(size: 20, weight: .bold))
                .foregroundColor(.white)
            Text(label)
                .font(AppFonts.display(size: 14))
                .foregroundColor(Color.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(AppColors.white10)
        .cornerRadius(12)
    }
}

private struct VIPBanner: View {
    let level: Int

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Noble Level \(level)")
                    .font(AppFonts.display(size: 16, weight: .bold))
                    .foregroundColor(AppColors.primary)
                Text("Your distinguished VIP status")
                    .font(AppFonts.display(size: 14))
                    .foregroundColor(Color.white.opacity(0.8))
            }
            Spacer()
            Image(systemName: "shield.lefthalf.filled")
                .font(.system(size: 40))
                .foregroundColor(AppColors.primary)
        }
        .padding()
        .background(LinearGradient(colors: [Color.teal, AppColors.primary.opacity(0.5)], startPoint: .leading, endPoint: .trailing))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

private struct GridSection: View {
    let items: [ProfileGridItem]
    private let gridItemLayout = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        LazyVGrid(columns: gridItemLayout, spacing: 12) {
            ForEach(items) { item in
                GridItemView(item: item)
            }
        }
        .padding(.horizontal)
    }
}

private struct GridItemView: View {
    let item: ProfileGridItem

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: item.iconName)
                .font(.title2)
                .foregroundColor(AppColors.primary)
            Text(item.title)
                .font(AppFonts.display(size: 16, weight: .bold))
                .foregroundColor(.white)
            Text(item.subtitle)
                .font(AppFonts.display(size: 14))
                .foregroundColor(Color.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(AppColors.white10)
        .cornerRadius(12)
    }
}


// MARK: - Previews
struct UserProfileView_Previews: PreviewProvider {
    static var previews: some View {
        UserProfileView()
    }
}
