import SwiftUI

struct AboutView: View {
    @StateObject private var localizationManager = LocalizationManager.shared
    
    let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
    let buildNumber = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 30) {
                    // App Logo và tên
                    VStack(spacing: 20) {
                        // App Logo với animation
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [.blue.opacity(0.2), .purple.opacity(0.1)],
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
                                            .stroke(
                                                LinearGradient(
                                                    colors: [.blue.opacity(0.5), .purple.opacity(0.5)],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 2
                                            )
                                    )
                            } else {
                                // Fallback nếu không có AppIcon
                                Image(systemName: "lock.shield.fill")
                                    .font(.system(size: 60, weight: .ultraLight))
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [.blue, .purple],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                            }
                        }
                        .scaleEffect(1.0)
                        .animation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true), value: UUID())
                        
                        // App Name
                        Text("FileLock Secure")
                            .font(.system(size: 36, weight: .black, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                        
                        // Tagline
                        Text(LocalizationManager.shared.appTagline)
                            .font(.title3)
                            .fontWeight(.medium)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding(.top, 20)
                    
                    // App Information
                    VStack(spacing: 20) {
                        // Version Info
                        InfoCard(
                            icon: "info.circle.fill",
                            iconColor: .blue,
                            title: LocalizationManager.shared.versionInfo,
                            content: "\(LocalizationManager.shared.version) \(appVersion) (\(LocalizationManager.shared.build) \(buildNumber))"
                        )
                        
                        // Developer Info
                        InfoCard(
                            icon: "person.circle.fill",
                            iconColor: .green,
                            title: LocalizationManager.shared.developer,
                            content: "Nael Nguyen"
                        )
                        
                        // Website Info
                        InfoCard(
                            icon: "globe",
                            iconColor: .orange,
                            title: LocalizationManager.shared.website,
                            content: "naelnguyen.dev",
                            isClickable: true,
                            onTap: {
                                if let url = URL(string: "https://naelnguyen.dev") {
                                    UIApplication.shared.open(url)
                                }
                            }
                        )
                    }
                    
                    // Language Selection Section
                    VStack(spacing: 20) {
                        Text("Language / Ngôn Ngữ")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        
                        HStack(spacing: 16) {
                            // Vietnamese Button
                            Button(action: {
                                LocalizationManager.shared.setLanguage(.vietnamese)
                            }) {
                                HStack(spacing: 8) {
                                    Text("🇻🇳")
                                        .font(.title2)
                                    
                                    Text("Tiếng Việt")
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(LocalizationManager.shared.currentLanguage == .vietnamese ? Color.blue : Color(.systemGray5))
                                )
                                .foregroundColor(LocalizationManager.shared.currentLanguage == .vietnamese ? .white : .primary)
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            // English Button
                            Button(action: {
                                LocalizationManager.shared.setLanguage(.english)
                            }) {
                                HStack(spacing: 8) {
                                    Text("🇺🇸")
                                        .font(.title2)
                                    
                                    Text("English")
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(LocalizationManager.shared.currentLanguage == .english ? Color.blue : Color(.systemGray5))
                                )
                                .foregroundColor(LocalizationManager.shared.currentLanguage == .english ? .white : .primary)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    
                    // Features Section
                    VStack(spacing: 20) {
                        Text(LocalizationManager.shared.features)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.primary)
                        
                        VStack(spacing: 12) {
                            FeatureRow(
                                icon: "lock.shield.fill",
                                iconColor: .blue,
                                title: LocalizationManager.shared.secureEncryption,
                                description: LocalizationManager.shared.secureEncryptionDesc
                            )
                            
                            FeatureRow(
                                icon: "doc.fill",
                                iconColor: .purple,
                                title: LocalizationManager.shared.fileSupport,
                                description: LocalizationManager.shared.fileSupportDesc
                            )
                            
                            FeatureRow(
                                icon: "wifi.slash",
                                iconColor: .green,
                                title: LocalizationManager.shared.offlineMode,
                                description: LocalizationManager.shared.offlineModeDesc
                            )
                            
                            FeatureRow(
                                icon: "key.fill",
                                iconColor: .orange,
                                title: LocalizationManager.shared.hashcodeBased,
                                description: LocalizationManager.shared.hashcodeBasedDesc
                            )
                        }
                    }
                    
                    // Copyright
                    VStack(spacing: 8) {
                        Text("© \(String(Calendar.current.component(.year, from: Date()))) Nael Nguyen")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text(LocalizationManager.shared.allRightsReserved)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 20)
                }
                .padding()
            }
            .navigationBarHidden(true)
            .background(Color(.systemGroupedBackground))
        }
    }
}

// MARK: - Info Card
struct InfoCard: View {
    let icon: String
    let iconColor: Color
    let title: String
    let content: String
    var isClickable: Bool = false
    var onTap: (() -> Void)? = nil
    
    var body: some View {
        Button(action: {
            if isClickable {
                onTap?()
            }
        }) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(iconColor)
                    .frame(width: 30)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text(content)
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                if isClickable {
                    Image(systemName: "arrow.up.right.square")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemBackground))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                isClickable ? Color.blue.opacity(0.3) : Color(.systemGray5),
                                lineWidth: isClickable ? 2 : 1
                            )
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
        .scaleEffect(isClickable ? 1.0 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isClickable)
    }
}

// MARK: - Feature Row
struct FeatureRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(iconColor)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.leading)
            }
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
        )
    }
}

#Preview {
    AboutView()
}
