import SwiftUI
import UniformTypeIdentifiers
import PhotosUI
import Photos
import UIKit



struct FileCryptoView: View {
    @StateObject private var cryptoManager = CryptoManager()
    @State private var hashcode = ""
    @State private var selectedFile: URL?
    @State private var selectedEncryptedFile: URL?
    @State private var isEncrypting = false
    @State private var isDecrypting = false
    @State private var showFilePicker = false
    @State private var showEncryptedFilePicker = false
    @State private var showSuccessAlert = false
    @State private var successMessage = ""
    @State private var showDecryptionErrorAlert = false
    @State private var decryptionErrorMessage = ""
    @State private var showFileSelectionOptions = false
    @State private var showEncryptedFileSelectionOptions = false
    @State private var showPhotosPicker = false
    @State private var selectedPhotos: [PhotosPickerItem] = []
    @State private var showShareSheet = false
    @State private var fileToShare: URL?
    
    // MARK: - Permission Requests
    private func requestPhotoLibraryPermission() {
        PHPhotoLibrary.requestAuthorization { status in
            DispatchQueue.main.async {
                switch status {
                case .authorized, .limited:
                    showPhotosPicker = true
                case .denied, .restricted:
                    print("Photo library access denied")
                case .notDetermined:
                    break
                @unknown default:
                    break
                }
            }
        }
    }
    

    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    headerSection
                    hashcodeSection
                    fileEncryptionSection
                    Divider()
                    fileDecryptionSection
                    infoSection
                }
                .padding()
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showFilePicker) {
                DocumentPicker(selectedURL: $selectedFile)
            }
            .sheet(isPresented: $showEncryptedFilePicker) {
                DocumentPicker(selectedURL: $selectedEncryptedFile)
            }
            .photosPicker(isPresented: $showPhotosPicker, selection: $selectedPhotos, maxSelectionCount: 1, matching: .any(of: [.images, .videos]))
            .sheet(isPresented: $showShareSheet) {
                if let fileToShare = fileToShare {
                    ShareSheet(activityItems: [fileToShare])
                }
            }
            .onChange(of: selectedPhotos) { newValue in
                Task {
                    if let item = newValue.first {
                        if let data = try? await item.loadTransferable(type: Data.self) {
                            // Tạo file tạm từ data
                            let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                            let fileName = "photo_\(Date().timeIntervalSince1970).jpg"
                            let fileURL = documentsPath.appendingPathComponent(fileName)
                            
                            do {
                                try data.write(to: fileURL)
                                selectedFile = fileURL
                            } catch {
                                print("Error saving photo: \(error)")
                            }
                        }
                    }
                }
            }
//            .alert(LocalizationManager.shared.success, isPresented: $showSuccessAlert) {
//                Button("OK") { }
//            } message: {
//                Text(successMessage)
//            }
            .alert(LocalizationManager.shared.error, isPresented: .constant(cryptoManager.errorMessage != nil)) {
                Button("OK") {
                    cryptoManager.clearError()
                }
            } message: {
                if let errorMessage = cryptoManager.errorMessage {
                    Text(errorMessage)
                }
            }
            .alert(LocalizationManager.shared.fileDecryptionErrorTitle, isPresented: $showDecryptionErrorAlert) {
                Button("OK") {
                    showDecryptionErrorAlert = false
                    decryptionErrorMessage = ""
                }
            } message: {
                Text(decryptionErrorMessage)
            }
        }
    }
    
    // MARK: - Header Section với animation hiện đại
    private var headerSection: some View {
        VStack(spacing: 16) {
            // App Logo với background glow
            ZStack {
                // Background glow circles
                ForEach(0..<3) { index in
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    .purple.opacity(0.3),
                                    .blue.opacity(0.2),
                                    .purple.opacity(0.1)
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
                Image(systemName: "doc.fill")
                    .font(.system(size: 50, weight: .ultraLight))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.white, .purple.opacity(0.9)],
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
                            colors: [.primary, .purple, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .shadow(color: .purple.opacity(0.3), radius: 2, x: 0, y: 1)
                
                Text(LocalizationManager.shared.fileCryptoTitle)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.primary, .purple],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            }
            
            // Description với modern card
            Text(LocalizationManager.shared.fileCryptoDescription)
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
                                        colors: [.purple.opacity(0.3), .blue.opacity(0.3)],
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
    }
    
    // MARK: - Hashcode Section với giao diện hiện đại
    private var hashcodeSection: some View {
        VStack(alignment: .leading, spacing: 16) {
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
                            colors: [.primary, .orange],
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
    }
    

    
    // MARK: - File Encryption Section với giao diện hiện đại
    private var fileEncryptionSection: some View {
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
                
                Text(LocalizationManager.shared.fileEncryptionTitle)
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
            
            VStack(alignment: .leading, spacing: 16) {
                if let selectedFile = selectedFile {
                    selectedFileView
                } else {
                    selectFileButton
                }
                
                if selectedFile != nil {
                    encryptButton
                }
            }
        }
    }
    
    private var selectedFileView: some View {
        Group {
            if let selectedFile = selectedFile {
                VStack(alignment: .leading, spacing: 8) {
                    Text(LocalizationManager.shared.fileSelected)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Image(systemName: "doc.fill")
                            .foregroundColor(.blue)
                        VStack(alignment: .leading) {
                            Text(selectedFile.lastPathComponent)
                                .font(.subheadline)
                                .fontWeight(.medium)
                            Text("\(LocalizationManager.shared.fileSize) \(formatFileSize(selectedFile))")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Button(action: { self.selectedFile = nil }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.red)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
            }
        }
    }
    
    private var selectFileButton: some View {
        Button(action: { showFileSelectionOptions = true }) {
            HStack(spacing: 12) {
                Image(systemName: "plus.circle.fill")
                    .font(.title3)
                    .foregroundColor(.white)
                
                Text(LocalizationManager.shared.selectFileToEncrypt)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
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
        }
        .buttonStyle(PlainButtonStyle())
        .confirmationDialog("Chọn file", isPresented: $showFileSelectionOptions, titleVisibility: .visible) {
            Button("Photos and Videos") {
                requestPhotoLibraryPermission()
            }
            
            Button("Browse") {
                showFilePicker = true
            }
            
            Button("Cancel", role: .cancel) { }
        }
    }
    
    private var encryptButton: some View {
        Button(action: encryptFile) {
            HStack(spacing: 12) {
                if isEncrypting {
                    ProgressView()
                        .scaleEffect(0.8)
                        .tint(.white)
                } else {
                    Image(systemName: "lock.fill")
                        .font(.title3)
                }
                
                Text(isEncrypting ? LocalizationManager.shared.encryptingText : LocalizationManager.shared.encryptFileButton)
                    .font(.headline)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                LinearGradient(
                    colors: [.blue, .cyan],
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
        .disabled(hashcode.isEmpty || isEncrypting)
        .buttonStyle(PlainButtonStyle())
    }
    
    // MARK: - File Decryption Section với giao diện hiện đại
    private var fileDecryptionSection: some View {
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
                
                Text(LocalizationManager.shared.fileDecryptionTitle)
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
            
            VStack(alignment: .leading, spacing: 16) {
                if let selectedEncryptedFile = selectedEncryptedFile {
                    selectedEncryptedFileView
                } else {
                    selectEncryptedFileButton
                }
                
                if selectedEncryptedFile != nil {
                    decryptButton
                }
            }
        }
    }
    
    private var selectedEncryptedFileView: some View {
        Group {
            if let selectedEncryptedFile = selectedEncryptedFile {
                VStack(alignment: .leading, spacing: 8) {
                    Text(LocalizationManager.shared.encryptedFileSelected)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Image(systemName: "doc.fill")
                            .foregroundColor(.purple)
                        VStack(alignment: .leading) {
                            Text(selectedEncryptedFile.lastPathComponent)
                                .font(.subheadline)
                                .fontWeight(.medium)
                            Text("\(LocalizationManager.shared.fileSize) \(formatFileSize(selectedEncryptedFile))")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Button(action: { self.selectedEncryptedFile = nil }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.red)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }
            }
        }
    }
    
    private var selectEncryptedFileButton: some View {
        Button(action: { showEncryptedFileSelectionOptions = true }) {
            HStack(spacing: 12) {
                Image(systemName: "plus.circle.fill")
                    .font(.title3)
                    .foregroundColor(.white)
                
                Text(LocalizationManager.shared.selectEncryptedFile)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                LinearGradient(
                    colors: [.purple, .pink],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .foregroundColor(.white)
            .cornerRadius(20)
            .shadow(color: .purple.opacity(0.3), radius: 10, x: 0, y: 5)
        }
        .buttonStyle(PlainButtonStyle())
        .confirmationDialog("Chọn file đã mã hóa", isPresented: $showEncryptedFileSelectionOptions, titleVisibility: .visible) {
            Button("Photos and Videos") {
                requestPhotoLibraryPermission()
            }
            
            Button("Browse") {
                showEncryptedFilePicker = true
            }
            
            Button("Cancel", role: .cancel) { }
        }
    }
    
    private var decryptButton: some View {
        Button(action: decryptFile) {
            HStack(spacing: 12) {
                if isDecrypting {
                    ProgressView()
                        .scaleEffect(0.8)
                        .tint(.white)
                } else {
                    Image(systemName: "lock.open.fill")
                        .font(.title3)
                }
                
                Text(isDecrypting ? LocalizationManager.shared.decryptingText : LocalizationManager.shared.decryptFileButton)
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
        .disabled(hashcode.isEmpty || isDecrypting)
        .buttonStyle(PlainButtonStyle())
    }
    
    // MARK: - Info Section với giao diện hiện đại
    private var infoSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "info.circle.fill")
                    .font(.title2)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .cyan],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                
                Text(LocalizationManager.shared.infoTitle)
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
                InfoRow(icon: "info.circle.fill", iconColor: .blue, text: LocalizationManager.shared.encryptedFileInfo)
                InfoRow(icon: "shield.fill", iconColor: .green, text: LocalizationManager.shared.aes256Info)
                InfoRow(icon: "wifi.slash", iconColor: .orange, text: LocalizationManager.shared.offlineInfo)
            }
            .padding(20)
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
    }
    
    private func encryptFile() {
        guard let fileURL = selectedFile else { return }
        
        isEncrypting = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            if let encryptedFileURL = cryptoManager.encryptFile(fileURL, with: hashcode) {
                    self.fileToShare = encryptedFileURL
                    showShareSheet = true
                selectedFile = nil
            }
            isEncrypting = false
        }
    }
    
    private func decryptFile() {
        guard let fileURL = selectedEncryptedFile else { return }
        
        isDecrypting = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let decryptedFileURL = cryptoManager.decryptFile(fileURL, with: hashcode) {
                let directoryName = decryptedFileURL.deletingLastPathComponent().lastPathComponent
                successMessage = "\(LocalizationManager.shared.decryptionSuccess)\n\(directoryName)/\(decryptedFileURL.lastPathComponent)"
                
                // Set decrypted file URL để hiện popup share
                fileToShare = decryptedFileURL
                
                // Hiện popup share thay vì success alert
                showShareSheet = true
                
                selectedEncryptedFile = nil
            } else {
                // Hiển thị popup lỗi giải mã file
                decryptionErrorMessage = LocalizationManager.shared.fileDecryptionError
                showDecryptionErrorAlert = true
            }
            isDecrypting = false
        }
    }
    
    private func selectFileFromDocuments() {
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        
        // Tạo một file test đơn giản để demo
        let testFileName = "test_file.txt"
        let testFileURL = documentsPath.appendingPathComponent(testFileName)
        
        // Tạo nội dung test
        let testContent = "Đây là file test để mã hóa\nNgày tạo: \(Date())\nNội dung: Hello FileLock Secure!"
        
        do {
            try testContent.write(to: testFileURL, atomically: true, encoding: .utf8)
            selectedFile = testFileURL
        } catch {
            print("Error creating test file: \(error)")
        }
    }
    
    private func formatFileSize(_ url: URL) -> String {
        do {
            let attributes = try FileManager.default.attributesOfItem(atPath: url.path)
            if let fileSize = attributes[.size] as? Int64 {
                let formatter = ByteCountFormatter()
                formatter.allowedUnits = [.useKB, .useMB, .useGB]
                formatter.countStyle = .file
                return formatter.string(fromByteCount: fileSize)
            }
        } catch {
            print("Error getting file size: \(error)")
        }
        return "Unknown"
    }
}

struct InfoRow: View {
    let icon: String
    let iconColor: Color
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .frame(width: 20)
            Text(text)
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
        }
    }
}

struct FilePicker: UIViewControllerRepresentable {
    @Binding var selectedURL: URL?
    
    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.data, .archive, .text, .image, .audio, .video])
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIDocumentPickerDelegate {
        let parent: FilePicker
        
        init(_ parent: FilePicker) {
            self.parent = parent
        }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first else { return }
            parent.selectedURL = url
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

#Preview {
    FileCryptoView()
}
