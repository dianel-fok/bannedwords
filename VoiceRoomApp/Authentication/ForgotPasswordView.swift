import SwiftUI

struct ForgotPasswordView: View {
    @State private var account = ""

    var body: some View {
        ZStack {
            AppColors.backgroundDark.ignoresSafeArea()

            Image("login-background")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
                .opacity(0.1)

            VStack {
                // Header
                Text("Forgot Password")
                    .font(AppFonts.display(size: 18, weight: .bold))
                    .foregroundColor(AppColors.primary)
                    .padding(.top, 60) // Adjusted for status bar

                Spacer()

                // Content
                VStack(spacing: 16) {
                    Text("Find Your Account")
                        .font(AppFonts.display(size: 34, weight: .bold))
                        .foregroundColor(.white)
                    Text("Enter your email or phone number")
                        .font(AppFonts.display(size: 16))
                        .foregroundColor(AppColors.textWhite70)
                }
                .padding(.bottom, 40)

                // Form
                VStack(spacing: 32) {
                    IconTextField(
                        iconName: "person.fill",
                        placeholder: "Enter your phone or email",
                        text: $account
                    )

                    PrimaryButton(title: "Send Code") {
                        // Send code action
                    }
                }
                .padding(.horizontal)

                Spacer()

                // Footer
                HStack(spacing: 4) {
                    Text("Remembered your password?")
                        .foregroundColor(AppColors.textWhite60)
                    Button(action: { /* Log In Action */ }) {
                        Text("Log In")
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.primary)
                    }
                }
                .font(AppFonts.display(size: 14))
                .padding(.bottom)
            }
            .padding()
        }
    }
}


struct ForgotPasswordView_Previews: PreviewProvider {
    static var previews: some View {
        ForgotPasswordView()
    }
}
