import SwiftUI

struct VerificationCodeView: View {
    @State private var code: [String] = Array(repeating: "", count: 6)
    @FocusState private var focusedField: Int?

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
                Text("Enter Code")
                    .font(AppFonts.display(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 60)

                Spacer()

                // Content
                VStack(spacing: 8) {
                    Text("We've sent a 6-digit code to")
                        .font(AppFonts.display(size: 16))
                        .foregroundColor(AppColors.textWhite70)
                    Text("+971 12 345 6789")
                        .font(AppFonts.display(size: 16, weight: .medium))
                        .foregroundColor(.white)
                }
                .padding(.bottom, 40)

                // Code Input
                HStack(spacing: 12) {
                    ForEach(0..<6) { index in
                        if index == 3 {
                            Text("-")
                                .font(.title)
                                .foregroundColor(Color.white.opacity(0.3))
                        }
                        TextField("", text: $code[index])
                            .frame(width: 48, height: 64)
                            .background(AppColors.white10)
                            .cornerRadius(12)
                            .foregroundColor(.white)
                            .font(AppFonts.display(size: 24, weight: .bold))
                            .multilineTextAlignment(.center)
                            .keyboardType(.numberPad)
                            .focused($focusedField, equals: index)
                            .onChange(of: code[index]) { newValue in
                                if newValue.count == 1 {
                                    if index < 5 {
                                        focusedField = index + 1
                                    } else {
                                        focusedField = nil
                                    }
                                }
                            }
                    }
                }

                PrimaryButton(title: "Verify") {
                    // Verification action
                }
                .padding(.top, 40)
                .padding(.horizontal)

                Spacer()

                // Footer
                HStack(spacing: 4) {
                    Text("Didn't receive code?")
                        .foregroundColor(AppColors.textWhite60)
                    Button(action: { /* Resend Code Action */ }) {
                        Text("Resend Code")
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

struct VerificationCodeView_Previews: PreviewProvider {
    static var previews: some View {
        VerificationCodeView()
    }
}
