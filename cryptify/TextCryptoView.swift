import SwiftUI

struct TextCryptoView: View {
    @StateObject private var cryptoManager = CryptoManager()
    @State private var hashcode = ""
    @State private var inputText = ""
    @State private var encryptedText = ""
    @State private var decryptedText = ""
    @State private var isEncrypting = false
    @State private var isDecrypting = false
    @State private var showCopiedAlert = false
    @State private var showDecryptionErrorAlert = false
    @State private var decryptionErrorMessage = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header với animation hiện đại
                    VStack(spacing: 16) {
                        // App Logo với background glow
                        ZStack {
                            // Background glow circles
                            ForEach(0..<3) { index in
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                .blue.opacity(0.3),
                                                .purple.opacity(0.2),
                                                .blue.opacity(0.1)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: CGFloat(80 + index * 20), height: CGFloat(80 + index * 20))
                                    .blur(radius: 20)
                                    .scaleEffect(1.0)
                                    .animation(
                                        .easeInOut(duration: 3.0 + Double(index))
                                        .repeatForever(autoreverses: true),
                                        value: UUID()
                                    )
                            }
                            
                            // Main icon với animation
                            Image(systemName: "lock.shield.fill")
                                .font(.system(size: 50, weight: .ultraLight))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.white, .blue.opacity(0.9)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .scaleEffect(1.0)
                                .animation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true), value: UUID())
                        }
                        
                        // App Title với modern typography
                        VStack(spacing: 8) {
                            Text("FileLock Secure")
                                .font(.system(size: 28, weight: .black, design: .rounded))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.primary, .blue, .purple],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .shadow(color: .blue.opacity(0.3), radius: 2, x: 0, y: 1)
                            
                            Text(LocalizationManager.shared.textCryptoTitle)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.primary, .blue],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        }
                        
                        // Description với modern card
                        Text(LocalizationManager.shared.textCryptoDescription)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1
                                            )
                                    )
                            )
                    }
                    .padding(.top, 24)
                    .opacity(1.0)
                    .animation(.easeIn(duration: 0.8), value: UUID())
                    
                    // Hashcode Input với hiệu ứng hiện đại
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "key.fill")
                                .font(.title2)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.orange, .red],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .rotationEffect(.degrees(hashcode.isEmpty ? 0 : 360))
                                .animation(.easeInOut(duration: 0.6), value: hashcode.isEmpty)
                            
                            Text(LocalizationManager.shared.hashcodeLabel)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.primary, .blue],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        }
                        
                        TextField(LocalizationManager.shared.hashcodePlaceholder, text: $hashcode)
                            .textFieldStyle(ModernTextFieldStyle())
                            .scaleEffect(hashcode.isEmpty ? 1.0 : 1.02)
                            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: hashcode.isEmpty)
                    }
                    .padding(.horizontal, 4)
                    
                    // Text Encryption Section với animation
                    VStack(alignment: .leading, spacing: 20) {
                        HStack {
                            Image(systemName: "lock.fill")
                                .font(.title2)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.blue, .cyan],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                            
                            Text(LocalizationManager.shared.textEncryptionTitle)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.primary, .blue],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text(LocalizationManager.shared.textToEncrypt)
                                .font(.headline)
                                .foregroundColor(.secondary)
                                .opacity(0.8)
                            
                            TextEditor(text: $inputText)
                                .frame(minHeight: 120)
                                .padding(12)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color(.systemGray6))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .stroke(
                                                    LinearGradient(
                                                        colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 2
                                                )
                                        )
                                )
                                .scaleEffect(inputText.isEmpty ? 1.0 : 1.01)
                                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: inputText.isEmpty)
                        }
                        
                        Button(action: encryptText) {
                            HStack(spacing: 12) {
                                if isEncrypting {
                                    ProgressView()
                                        .scaleEffect(0.8)
                                        .tint(.white)
                                } else {
                                    Image(systemName: "lock.fill")
                                        .font(.title3)
                                }
                                Text(isEncrypting ? LocalizationManager.shared.encryptingText : LocalizationManager.shared.encryptButton)
                                    .font(.headline)
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(20)
                            .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                            .scaleEffect(isEncrypting ? 0.95 : 1.0)
                            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isEncrypting)
                        }
                        .disabled(hashcode.isEmpty || inputText.isEmpty || isEncrypting)
                        .buttonStyle(PlainButtonStyle())
                        
                        if !encryptedText.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text(LocalizationManager.shared.encryptedTextResult)
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                                    .opacity(0.8)
                                
                                Text(encryptedText)
                                    .font(.caption)
                                    .padding(16)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(.ultraThinMaterial)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 16)
                                                    .stroke(
                                                        LinearGradient(
                                                            colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        ),
                                                        lineWidth: 1
                                                    )
                                            )
                                    )
                                
                                Button(action: copyToClipboard) {
                                    HStack(spacing: 12) {
                                        Image(systemName: "doc.on.doc.fill")
                                            .font(.title3)
                                            .foregroundColor(.white)
                                        
                                        Text(LocalizationManager.shared.copyButton)
                                            .font(.headline)
                                            .fontWeight(.semibold)
                                            .foregroundColor(.white)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(
                                        LinearGradient(
                                            colors: [.green, .teal],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .foregroundColor(.white)
                                    .cornerRadius(20)
                                    .shadow(color: .green.opacity(0.3), radius: 10, x: 0, y: 5)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                    }
                    
                    Divider()
                    
                    // Text Decryption Section với giao diện hiện đại
                    VStack(alignment: .leading, spacing: 20) {
                        HStack {
                            Image(systemName: "lock.open.fill")
                                .font(.title2)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.green, .teal],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                            
                            Text(LocalizationManager.shared.textDecryptionTitle)
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.primary, .green],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text(LocalizationManager.shared.encryptedText)
                                .font(.headline)
                                .foregroundColor(.secondary)
                                .opacity(0.8)
                            
                            TextEditor(text: $encryptedText)
                                .frame(minHeight: 120)
                                .padding(12)
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color(.systemGray6))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .stroke(
                                                    LinearGradient(
                                                        colors: [.green.opacity(0.3), .teal.opacity(0.3)],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    ),
                                                    lineWidth: 2
                                                )
                                        )
                                )
                                .scaleEffect(encryptedText.isEmpty ? 1.0 : 1.01)
                                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: encryptedText.isEmpty)
                        }
                        
                        Button(action: decryptText) {
                            HStack(spacing: 12) {
                                if isDecrypting {
                                    ProgressView()
                                        .scaleEffect(0.8)
                                        .tint(.white)
                                } else {
                                    Image(systemName: "lock.open.fill")
                                        .font(.title3)
                                }
                                
                                Text(isDecrypting ? LocalizationManager.shared.decryptingText : LocalizationManager.shared.decryptButton)
                                    .font(.headline)
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [.green, .teal],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(20)
                            .shadow(color: .green.opacity(0.3), radius: 10, x: 0, y: 5)
                            .scaleEffect(isDecrypting ? 0.95 : 1.0)
                            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isDecrypting)
                        }
                        .disabled(hashcode.isEmpty || encryptedText.isEmpty || isDecrypting)
                        .buttonStyle(PlainButtonStyle())
                        
                        if !decryptedText.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text(LocalizationManager.shared.decryptedText)
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                                    .opacity(0.8)
                                
                                Text(decryptedText)
                                    .font(.body)
                                    .padding(16)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        RoundedRectangle(cornerRadius: 16)
                                            .fill(.ultraThinMaterial)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 16)
                                                    .stroke(
                                                        LinearGradient(
                                                            colors: [.green.opacity(0.3), .teal.opacity(0.3)],
                                                            startPoint: .topLeading,
                                                            endPoint: .bottomTrailing
                                                        ),
                                                        lineWidth: 1
                                                    )
                                            )
                                    )
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationBarHidden(true)
            .alert(LocalizationManager.shared.copiedAlert, isPresented: $showCopiedAlert) {
                Button("OK") { }
            } message: {
                Text(LocalizationManager.shared.copiedAlert)
            }
            .alert("Error", isPresented: .constant(cryptoManager.errorMessage != nil)) {
                Button("OK") {
                    cryptoManager.clearError()
                }
            } message: {
                if let errorMessage = cryptoManager.errorMessage {
                    Text(errorMessage)
                }
            }
            .alert("Decryption Error", isPresented: $showDecryptionErrorAlert) {
                Button("OK") {
                    showDecryptionErrorAlert = false
                    decryptionErrorMessage = ""
                }
            } message: {
                Text(decryptionErrorMessage)
            }
        }
    }
    
    private func encryptText() {
        isEncrypting = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let encrypted = cryptoManager.encryptText(inputText, with: hashcode) {
                encryptedText = encrypted
            }
            isEncrypting = false
        }
    }
    
    private func decryptText() {
        isDecrypting = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let decrypted = cryptoManager.decryptText(encryptedText, with: hashcode) {
                decryptedText = decrypted
            } else {
                // Hiển thị popup lỗi giải mã
                                     decryptionErrorMessage = LocalizationManager.shared.textDecryptionError
                showDecryptionErrorAlert = true
                decryptedText = "" // Xóa text đã giải mã cũ
            }
            isDecrypting = false
        }
    }
    
    private func copyToClipboard() {
        UIPasteboard.general.string = encryptedText
        showCopiedAlert = true
    }
}


// MARK: - Custom TextField Style
struct ModernTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemGray6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                    )
            )
            .font(.body)
    }
}

#Preview {
    TextCryptoView()
}
