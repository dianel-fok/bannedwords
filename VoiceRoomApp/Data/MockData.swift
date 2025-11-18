import SwiftUI

struct MockData {
    static let bannerItems: [BannerItem] = [
        BannerItem(title: "Star Host of the Week", subtitle: "Discover the most charming voice", imageName: "banner-1"),
        BannerItem(title: "Hot Gaming Event", subtitle: "Join the team and win big", imageName: "banner-2")
    ]

    static let recommendedRooms: [Room] = [
        Room(
            category: "Gaming",
            categoryColor: "#f2b90d", // primary
            title: "Let's Play Together!",
            description: "Chill session and fun party games.",
            onlineCount: 987,
            isLocked: true,
            hostAvatars: ["avatar-1", "avatar-2", "avatar-3"],
            coverImageName: "room-1"
        ),
        Room(
            category: "Music",
            categoryColor: "#34D399", // emerald-400
            title: "Midnight Melodies",
            description: "Share your favorite songs with us.",
            onlineCount: 1200,
            isLocked: false,
            hostAvatars: ["avatar-4", "avatar-5"],
            coverImageName: "room-2"
        ),
        Room(
            category: "Chit-Chat",
            categoryColor: "#60A5FA", // sky-400
            title: "Afternoon Coffee Talk",
            description: "A place to relax and hang out.",
            onlineCount: 643,
            isLocked: false,
            hostAvatars: ["avatar-6", "avatar-7", "avatar-8"],
            coverImageName: "room-3"
        )
    ]

    static let featuredGames: [Game] = [
        Game(title: "Ludo Stars", imageName: "game-1"),
        Game(title: "Carrom Kings", imageName: "game-2"),
        Game(title: "Pyramid's Treasure", imageName: "game-3"),
        Game(title: "Oasis Poker", imageName: "game-4"),
        Game(title: "Desert Dash", imageName: "game-5"),
        Game(title: "Sultan's Quest", imageName: "game-6")
    ]

    static let userProfile = User(
        id: "12345678",
        name: "Karim",
        level: 25,
        location: "Riyadh, Saudi Arabia",
        following: 1205,
        followers: "15.8K",
        likes: "98K",
        avatarImageName: "avatar-karim",
        nobleLevel: 5
    )

    static let profileGridItems: [ProfileGridItem] = [
        ProfileGridItem(iconName: "star.fill", title: "Achievements Wall", subtitle: "View your medals"),
        ProfileGridItem(iconName: "car.fill", title: "My Mounts", subtitle: "Showcase your vehicles"),
        ProfileGridItem(iconName: "gift.fill", title: "Gifts Wall", subtitle: "Gifts from friends"),
        ProfileGridItem(iconName: "archivebox.fill", title: "My Backpack", subtitle: "Your virtual items")
    ]
}
