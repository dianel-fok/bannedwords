import Foundation

// Represents an item in the top banner carousel
struct BannerItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let imageName: String
}

// Represents a single voice room in the list
struct Room: Identifiable {
    let id = UUID()
    let category: String
    let categoryColor: String // Hex color string
    let title: String
    let description: String
    let onlineCount: Int
    let isLocked: Bool
    let hostAvatars: [String] // Image names or URLs
    let coverImageName: String
}
