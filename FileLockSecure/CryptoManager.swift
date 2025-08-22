import Foundation
import CryptoKit
import CommonCrypto
import Security

class CryptoManager: ObservableObject {
    @Published var isProcessing = false
    @Published var errorMessage: String?
    
    // MARK: - Text Encryption/Decryption
    
    func encryptText(_ text: String, with hashcode: String) -> String? {
        guard !text.isEmpty, !hashcode.isEmpty else {
            errorMessage = LocalizationManager.shared.textAndHashcodeEmpty
            return nil
        }
        
        do {
            let key = generateKey(from: hashcode)
            let data = text.data(using: .utf8)!
            let encryptedData = try encrypt(data: data, with: key)
            return encryptedData.base64EncodedString()
        } catch {
            errorMessage = "\(LocalizationManager.shared.encryptionError) \(error.localizedDescription)"
            return nil
        }
    }
    
    func decryptText(_ encryptedText: String, with hashcode: String) -> String? {
        guard !encryptedText.isEmpty, !hashcode.isEmpty else {
            errorMessage = LocalizationManager.shared.encryptedTextAndHashcodeEmpty
            return nil
        }
        
        do {
            let key = generateKey(from: hashcode)
            guard let encryptedData = Data(base64Encoded: encryptedText) else {
                errorMessage = LocalizationManager.shared.invalidEncryptedText
                return nil
            }
            let decryptedData = try decrypt(data: encryptedData, with: key)
            return String(data: decryptedData, encoding: .utf8)
        } catch {
            errorMessage = "\(LocalizationManager.shared.decryptionError) \(error.localizedDescription)"
            return nil
        }
    }
    
    // MARK: - File Encryption/Decryption
    
    func encryptFile(_ fileURL: URL, with hashcode: String) -> URL? {
        guard !hashcode.isEmpty else {
            errorMessage = LocalizationManager.shared.hashcodeEmpty
            return nil
        }
        
        do {
            let key = generateKey(from: hashcode)
            let fileData = try Data(contentsOf: fileURL)
            let encryptedData = try encrypt(data: fileData, with: key)
            
            // Lưu file đã mã hóa tại thư mục chứa file gốc
            let originalDirectory = fileURL.deletingLastPathComponent()
            let encryptedFileName = "encrypted_\(fileURL.lastPathComponent)"
            let encryptedFileURL = originalDirectory.appendingPathComponent(encryptedFileName)
            
            try encryptedData.write(to: encryptedFileURL)
            return encryptedFileURL
        } catch {
            errorMessage = "\(LocalizationManager.shared.fileEncryptionError) \(error.localizedDescription)"
            return nil
        }
    }
    
    func decryptFile(_ fileURL: URL, with hashcode: String) -> URL? {
        guard !hashcode.isEmpty else {
            errorMessage = LocalizationManager.shared.hashcodeEmpty
            return nil
        }
        
        do {
            let key = generateKey(from: hashcode)
            let encryptedData = try Data(contentsOf: fileURL)
            let decryptedData = try decrypt(data: encryptedData, with: key)
            
            // Lưu file đã giải mã tại thư mục chứa file đã mã hóa
            let originalDirectory = fileURL.deletingLastPathComponent()
            let decryptedFileName = "decrypted_\(fileURL.lastPathComponent)"
            let decryptedFileURL = originalDirectory.appendingPathComponent(decryptedFileName)
            
            try decryptedData.write(to: decryptedFileURL)
            return decryptedFileURL
        } catch {
            errorMessage = "\(LocalizationManager.shared.fileDecryptionErrorShort) \(error.localizedDescription)"
            return nil
        }
    }
    
    // MARK: - Private Methods
    
    private func generateKey(from hashcode: String) -> Data {
        let hash = SHA256.hash(data: hashcode.data(using: .utf8)!)
        return Data(hash)
    }
    
    private func encrypt(data: Data, with key: Data) throws -> Data {
        let keyData = key.prefix(32) // AES-256 requires 32 bytes
        
        // Generate random IV for better security
        var iv = Data(count: 16)
        let result = iv.withUnsafeMutableBytes { mutableBytes in
            SecRandomCopyBytes(kSecRandomDefault, 16, mutableBytes.baseAddress!)
        }
        guard result == errSecSuccess else {
            throw CryptoError.encryptionFailed
        }
        
        let initialSize = data.count + kCCBlockSizeAES128
        var encryptedData = Data(count: initialSize)
        var numBytesEncrypted: size_t = 0
        
        // Create separate buffers to avoid overlapping access
        let keyBytes = keyData
        let dataBytes = data
        let ivBytes = iv
        let bufferSize = encryptedData.count
        
        let status = keyBytes.withUnsafeBytes { keyBytesPtr in
            dataBytes.withUnsafeBytes { dataBytesPtr in
                encryptedData.withUnsafeMutableBytes { encryptedBytesPtr in
                    ivBytes.withUnsafeBytes { ivBytesPtr in
                        CCCrypt(
                            CCOperation(kCCEncrypt),
                            CCAlgorithm(kCCAlgorithmAES),
                            CCOptions(kCCOptionPKCS7Padding),
                            keyBytesPtr.baseAddress,
                            keyData.count,
                            ivBytesPtr.baseAddress,
                            dataBytesPtr.baseAddress,
                            data.count,
                            encryptedBytesPtr.baseAddress,
                            bufferSize,
                            &numBytesEncrypted
                        )
                    }
                }
            }
        }
        
        guard status == kCCSuccess else {
            throw CryptoError.encryptionFailed
        }
        
        // Create a new Data object with the correct size to avoid overlapping access
        let resultData = Data(encryptedData.prefix(numBytesEncrypted))
        
        // Prepend IV to encrypted data for decryption
        var finalData = iv
        finalData.append(resultData)
        
        return finalData
    }
    
    private func decrypt(data: Data, with key: Data) throws -> Data {
        let keyData = key.prefix(32)
        
        // Extract IV from the beginning of encrypted data
        guard data.count >= 16 else {
            throw CryptoError.decryptionFailed
        }
        
        let iv = data.prefix(16)
        let encryptedData = data.dropFirst(16)
        
        let initialSize = encryptedData.count
        var decryptedData = Data(count: initialSize)
        var numBytesDecrypted: size_t = 0
        
        // Create separate buffers to avoid overlapping access
        let keyBytes = keyData
        let encryptedDataBytes = encryptedData
        let ivBytes = iv
        let bufferSize = decryptedData.count
        
        let status = keyBytes.withUnsafeBytes { keyBytesPtr in
            encryptedDataBytes.withUnsafeBytes { dataBytesPtr in
                decryptedData.withUnsafeMutableBytes { decryptedBytesPtr in
                    ivBytes.withUnsafeBytes { ivBytesPtr in
                        CCCrypt(
                            CCOperation(kCCDecrypt),
                            CCAlgorithm(kCCAlgorithmAES),
                            CCOptions(kCCOptionPKCS7Padding),
                            keyBytesPtr.baseAddress,
                            keyData.count,
                            ivBytesPtr.baseAddress,
                            dataBytesPtr.baseAddress,
                            encryptedData.count,
                            decryptedBytesPtr.baseAddress,
                            bufferSize,
                            &numBytesDecrypted
                        )
                    }
                }
            }
        }
        
        guard status == kCCSuccess else {
            throw CryptoError.decryptionFailed
        }
        
        // Create a new Data object with the correct size to avoid overlapping access
        let resultData = Data(decryptedData.prefix(numBytesDecrypted))
        return resultData
    }
    
    func clearError() {
        errorMessage = nil
    }
}

// MARK: - Error Types

enum CryptoError: Error, LocalizedError {
    case encryptionFailed
    case decryptionFailed
    
    var errorDescription: String? {
        switch self {
        case .encryptionFailed:
            return LocalizationManager.shared.cryptoErrorEncryptionFailed
        case .decryptionFailed:
            return LocalizationManager.shared.cryptoErrorDecryptionFailed
        }
    }
}
