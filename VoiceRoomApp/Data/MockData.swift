import SwiftUI

struct MockData {
    static let bannerItems: [BannerItem] = [
        BannerItem(title: "Star Host of the Week", subtitle: "Discover the most charming voice"),
        BannerItem(title: "Hot Gaming Event", subtitle: "Join the team and win big")
    ]

    static let recommendedRooms: [Room] = [
        Room(
            category: "Gaming",
            categoryColor: "#f2b90d", // primary
            title: "Let's Play Together!",
            description: "Chill session and fun party games.",
            onlineCount: 987,
            isLocked: true,
            hostAvatarCount: 3
        ),
        Room(
            category: "Music",
            categoryColor: "#34D399", // emerald-400
            title: "Midnight Melodies",
            description: "Share your favorite songs with us.",
            onlineCount: 1200,
            isLocked: false,
            hostAvatarCount: 2
        ),
        Room(
            category: "Chit-Chat",
            categoryColor: "#60A5FA", // sky-400
            title: "Afternoon Coffee Talk",
            description: "A place to relax and hang out.",
            onlineCount: 643,
            isLocked: false,
            hostAvatarCount: 3
        )
    ]

    static let featuredGames: [Game] = [
        Game(title: "Ludo Stars"),
        Game(title: "Carrom Kings"),
        Game(title: "Pyramid's Treasure"),
        Game(title: "Oasis Poker"),
        Game(title: "Desert Dash"),
        Game(title: "Sultan's Quest")
    ]

    static let userProfile = User(
        id: "12345678",
        name: "Karim",
        level: 25,
        location: "Riyadh, Saudi Arabia",
        following: 1205,
        followers: "15.8K",
        likes: "98K",
        nobleLevel: 5
    )

    static let profileGridItems: [ProfileGridItem] = [
        ProfileGridItem(iconName: "star.fill", title: "Achievements Wall", subtitle: "View your medals"),
        ProfileGridItem(iconName: "car.fill", title: "My Mounts", subtitle: "Showcase your vehicles"),
        ProfileGridItem(iconName: "gift.fill", title: "Gifts Wall", subtitle: "Gifts from friends"),
        ProfileGridItem(iconName: "archivebox.fill", title: "My Backpack", subtitle: "Your virtual items")
    ]
}
