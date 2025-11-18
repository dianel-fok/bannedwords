import SwiftUI

struct GamesHomeView: View {
    private let gridItemLayout = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        ZStack {
            AppColors.backgroundDark.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    HeaderView()

                    BannerCarouselView(items: MockData.bannerItems)
                        .padding(.top, 8)

                    FilterChipsView()
                        .padding(.top, 16)

                    GameGridView(games: MockData.featuredGames)
                        .padding()
                }
            }
            .ignoresSafeArea(edges: .top)
        }
    }
}

// MARK: - Subviews

private struct HeaderView: View {
    var body: some View {
        HStack {
            Image("avatar-1") // Using a mock avatar
                .resizable()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
                .overlay(Circle().stroke(AppColors.primary, lineWidth: 2))

            Text("Welcome, Khalid")
                .font(AppFonts.display(size: 18, weight: .bold))
                .foregroundColor(.white)

            Spacer()

            Image(systemName: "magnifyingglass")
                .font(.title2)
                .foregroundColor(.white)
        }
        .padding()
        .padding(.top, 50) // Safe area padding
        .background(AppColors.backgroundDark)
    }
}

private struct FilterChipsView: View {
    let filters = ["Featured", "Popular", "New", "Card & Board", "Strategy"]
    @State private var selectedFilter = "Featured"

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(filters, id: \.self) { filter in
                    Text(filter)
                        .font(AppFonts.display(size: 14, weight: .medium))
                        .padding(.horizontal, 16)
                        .frame(height: 36)
                        .background(selectedFilter == filter ? AppColors.primary : AppColors.white10)
                        .foregroundColor(selectedFilter == filter ? AppColors.backgroundDark : .white)
                        .cornerRadius(.infinity)
                        .onTapGesture {
                            selectedFilter = filter
                        }
                }
            }
            .padding(.horizontal)
        }
    }
}

private struct GameGridView: View {
    let games: [Game]
    private let gridItemLayout = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        LazyVGrid(columns: gridItemLayout, spacing: 12) {
            ForEach(games) { game in
                GameCardView(game: game)
            }
        }
    }
}

private struct GameCardView: View {
    let game: Game

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(game.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 210)
                 .overlay(
                    LinearGradient(
                        gradient: Gradient(colors: [.clear, .black.opacity(0.8)]),
                        startPoint: .center,
                        endPoint: .bottom
                    )
                )

            Text(game.title)
                .font(AppFonts.display(size: 16, weight: .bold))
                .foregroundColor(.white)
                .padding()
        }
        .frame(height: 210)
        .cornerRadius(16)
        .clipped()
    }
}


// MARK: - Previews
struct GamesHomeView_Previews: PreviewProvider {
    static var previews: some View {
        GamesHomeView()
    }
}
