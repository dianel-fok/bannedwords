import SwiftUI

struct PrimaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFonts.display(size: 18, weight: .bold))
                .foregroundColor(AppColors.backgroundDark)
                .frame(maxWidth: .infinity)
                .padding()
                .background(AppColors.primary)
                .cornerRadius(.infinity)
                .shadow(color: AppColors.primary.opacity(0.2), radius: 10, y: 5)
        }
    }
}

struct PrimaryButton_Previews: PreviewProvider {
    static var previews: some View {
        PrimaryButton(title: "Log In") {
            print("Button tapped")
        }
        .padding()
        .background(AppColors.backgroundDark)
        .previewLayout(.sizeThatFits)
    }
}
