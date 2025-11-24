import SwiftUI

struct LoginView: View {
    @State private var account = ""
    @State private var password = ""

    var body: some View {
        ZStack {
            AppColors.backgroundDark.ignoresSafeArea()

            // Background is now part of the dark theme

            VStack {
                Spacer()

                // Header
                Text("Log in")
                    .font(AppFonts.display(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.bottom, 40)

                // Form
                VStack(spacing: 24) {
                    IconTextField(
                        iconName: "person.fill",
                        placeholder: "Enter your phone or email",
                        text: $account
                    )

                    VStack(alignment: .trailing, spacing: 8) {
                        IconTextField(
                            iconName: "lock.fill",
                            placeholder: "Enter your password",
                            text: $password,
                            isSecure: true
                        )
                        Button(action: { /* Forgot password action */ }) {
                            Text("Forgot Password?")
                                .font(AppFonts.display(size: 14))
                                .foregroundColor(AppColors.primary.opacity(0.8))
                        }
                    }
                }
                .padding(.horizontal)

                PrimaryButton(title: "Log In") {
                    // Log in action
                }
                .padding(.horizontal)
                .padding(.top, 20)

                // Divider
                HStack {
                    Rectangle().frame(height: 1).foregroundColor(AppColors.white10)
                    Text("OR")
                        .font(AppFonts.display(size: 14))
                        .foregroundColor(AppColors.textWhite60)
                    Rectangle().frame(height: 1).foregroundColor(AppColors.white10)
                }
                .padding(.vertical, 30)
                .padding(.horizontal)

                // Social Logins
                HStack(spacing: 24) {
                    SocialLoginButton(iconName: "g.circle.fill")
                    SocialLoginButton(iconName: "f.circle.fill")
                    SocialLoginButton(iconName: "apple.logo")
                }

                Spacer()

                // Sign Up
                HStack(spacing: 4) {
                    Text("Don't have an account?")
                        .foregroundColor(AppColors.textWhite60)
                    Button(action: { /* Sign Up Action */ }) {
                        Text("Sign Up")
                            .fontWeight(.bold)
                            .foregroundColor(AppColors.primary)
                    }
                }
                .font(AppFonts.display(size: 14))
            }
            .padding()
        }
    }
}

struct SocialLoginButton: View {
    let iconName: String
    var body: some View {
        Button(action: {}) {
            Image(systemName: iconName)
                .font(.title)
                .foregroundColor(.white)
                .frame(width: 56, height: 56)
                .background(AppColors.white10)
                .clipShape(Circle())
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
