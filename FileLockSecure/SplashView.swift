import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0.0
    @State private var textOpacity: Double = 0.0
    @State private var textOffset: CGFloat = 50
    @State private var gradientRotation: Double = 0.0
    
    let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
    let buildNumber = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    
    var body: some View {
        ZStack {
            // Background gradient
            // Animated background circles
            ForEach(0..<6) { index in
                Circle()
                    .fill(Color.white.opacity(0.1))
                    .frame(width: CGFloat.random(in: 50...150))
                    .offset(
                        x: CGFloat.random(in: -200...200),
                        y: CGFloat.random(in: -400...400)
                    )
                    .animation(
                        .easeInOut(duration: Double.random(in: 3...6))
                        .repeatForever(autoreverses: true),
                        value: UUID()
                    )
            }
            
            VStack(spacing: 30) {
                Spacer()
                
                // App Logo và tên
                VStack(spacing: 20) {
                    // App Logo với animation
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.white.opacity(0.2), .white.opacity(0.1)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 120, height: 120)
                            .blur(radius: 20)
                        
                        // Sử dụng App Icon từ Assets
                        if let appIcon = UIImage(named: "AppIcon") {
                            Image(uiImage: appIcon)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 80, height: 80)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                )
                        } else {
                            // Fallback nếu không có AppIcon
                            Image(systemName: "lock.shield.fill")
                                .font(.system(size: 60, weight: .ultraLight))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.white, .blue.opacity(0.8)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                        }
                    }
                    .scaleEffect(logoScale)
                    .opacity(logoOpacity)
                    
                    // App Name
                    Text("FileLock Secure")
                        .font(.system(size: 36, weight: .black, design: .rounded))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.white, .blue],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .opacity(textOpacity)
                        .offset(y: textOffset)
                    
                    // Tagline
                    Text("Secure Encryption & Decryption")
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .opacity(textOpacity)
                        .offset(y: textOffset)
                }
                
                Spacer()
                
                // Developer Info
                VStack(spacing: 15) {
                    // Developer name
                    HStack(spacing: 12) {
                        Image(systemName: "person.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                        
                        Text("Nael Nguyen")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                    }
                    .opacity(textOpacity)
                    .offset(y: textOffset)
                    
                    // Website
                    HStack(spacing: 12) {
                        Image(systemName: "globe")
                            .font(.title2)
                            .foregroundColor(.green)
                        
                        Text("naelnguyen.dev")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }
                    .opacity(textOpacity)
                    .offset(y: textOffset)
                    
                    // Version info
                    HStack(spacing: 8) {
                        Text("Version \(appVersion)")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.blue)
                        
                        Text("•")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.7))
                        
                        Text("Build \(buildNumber)")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.green)
                    }
                    .opacity(textOpacity)
                    .offset(y: textOffset)
                }
                
                Spacer()
                
                // Loading indicator
                HStack(spacing: 8) {
                    ForEach(0..<3) { index in
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 8, height: 8)
                            .scaleEffect(1.0)
                            .animation(
                                .easeInOut(duration: 0.6)
                                .repeatForever()
                                .delay(Double(index) * 0.2),
                                value: UUID()
                            )
                    }
                }
                .opacity(textOpacity)
                .offset(y: textOffset)
                
                Spacer()
            }
            .padding(.horizontal, 40)
        }
        .onAppear {
            startAnimations()
        }
        .onChange(of: isActive) { newValue in
            if newValue {
                // Navigate to main app after delay
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    NotificationCenter.default.post(name: .splashDismissed, object: nil)
                }
            }
        }
    }
    
    private func startAnimations() {
        // Start gradient rotation
        gradientRotation = 360
        
        // Logo animation
        withAnimation(.easeOut(duration: 1.0)) {
            logoScale = 1.0
            logoOpacity = 1.0
        }
        
        // Text animation with delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(.easeOut(duration: 0.8)) {
                textOpacity = 1.0
                textOffset = 0
            }
        }
        
        // Auto dismiss after 3 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            withAnimation(.easeInOut(duration: 0.5)) {
                isActive = true
            }
        }
    }
}


// MARK: - Notification Extension
extension Notification.Name {
    static let splashDismissed = Notification.Name("splashDismissed")
}

#Preview {
    SplashView()
}
