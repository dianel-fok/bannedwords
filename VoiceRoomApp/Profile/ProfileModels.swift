import Foundation

// Represents a user's profile data
struct User {
    let id: String
    let name: String
    let level: Int
    let location: String
    let following: Int
    let followers: String // Using String to represent "15.8K"
    let likes: String     // Using String to represent "98K"
    let avatarImageName: String
    let nobleLevel: Int
}

// Represents an item in the grid on the profile page
struct ProfileGridItem: Identifiable {
    let id = UUID()
    let iconName: String
    let title: String
    let subtitle: String
}
