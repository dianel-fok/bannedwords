import SwiftUI

struct BannerCarouselView: View {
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

struct BannerCardView: View {
    let item: BannerItem

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            AppColors.primary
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
