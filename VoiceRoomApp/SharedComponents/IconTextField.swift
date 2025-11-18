import SwiftUI

struct IconTextField: View {
    let iconName: String
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false

    var body: some View {
        HStack {
            Image(systemName: iconName)
                .foregroundColor(AppColors.primary)
                .padding(.leading)

            if isSecure {
                SecureField(placeholder, text: $text)
                    .foregroundColor(AppColors.textWhite)
                    .tint(AppColors.primary)
                    .padding(.vertical)
            } else {
                TextField(placeholder, text: $text)
                    .foregroundColor(AppColors.textWhite)
                    .tint(AppColors.primary)
                    .padding(.vertical)
            }
        }
        .background(AppColors.white10)
        .cornerRadius(.infinity)
    }
}

struct IconTextField_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            IconTextField(
                iconName: "person.fill",
                placeholder: "Enter your phone or email",
                text: .constant("")
            )
            IconTextField(
                iconName: "lock.fill",
                placeholder: "Enter your password",
                text: .constant(""),
                isSecure: true
            )
        }
        .padding()
        .background(AppColors.backgroundDark)
        .previewLayout(.sizeThatFits)
    }
}
