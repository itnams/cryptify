import Foundation
import SwiftUI

class LocalizationManager: ObservableObject {
    static let shared = LocalizationManager()
    
    @Published var currentLanguage: Language = .english
    
    private init() {
        // Load saved language from UserDefaults
        if let savedLanguage = UserDefaults.standard.string(forKey: "selectedLanguage"),
           let language = Language(rawValue: savedLanguage) {
            currentLanguage = language
        }
    }
    
    func setLanguage(_ language: Language) {
        currentLanguage = language
        UserDefaults.standard.set(language.rawValue, forKey: "selectedLanguage")
    }
    
    // MARK: - Common Strings
    var appName: String {
        switch currentLanguage {
        case .english:
            return "FileLock Secure"
        case .vietnamese:
            return "FileLock Secure"
        }
    }
    
    var appTagline: String {
        switch currentLanguage {
        case .english:
            return "Secure Encryption & Decryption"
        case .vietnamese:
            return "Mã Hóa & Giải Mã An Toàn"
        }
    }
    
    var chooseLanguage: String {
        switch currentLanguage {
        case .english:
            return "Choose Your Language"
        case .vietnamese:
            return "Chọn Ngôn Ngữ Của Bạn"
        }
    }
    
    var continueButton: String {
        switch currentLanguage {
        case .english:
            return "Continue"
        case .vietnamese:
            return "Tiếp Tục"
        }
    }
    
    // MARK: - Text Crypto Strings
    var textCryptoTitle: String {
        switch currentLanguage {
        case .english:
            return "Text Encryption & Decryption"
        case .vietnamese:
            return "Mã Hóa & Giải Mã Text"
        }
    }
    
    var textCryptoDescription: String {
        switch currentLanguage {
        case .english:
            return "Use hashcode to securely encrypt and decrypt text"
        case .vietnamese:
            return "Sử dụng hashcode để mã hóa và giải mã text an toàn"
        }
    }
    
    var hashcodeLabel: String {
        switch currentLanguage {
        case .english:
            return "Hashcode"
        case .vietnamese:
            return "Hashcode"
        }
    }
    
    var hashcodePlaceholder: String {
        switch currentLanguage {
        case .english:
            return "Enter your hashcode"
        case .vietnamese:
            return "Nhập hashcode của bạn"
        }
    }
    
    var textEncryptionTitle: String {
        switch currentLanguage {
        case .english:
            return "Text Encryption"
        case .vietnamese:
            return "Mã Hóa Text"
        }
    }
    
    var textToEncrypt: String {
        switch currentLanguage {
        case .english:
            return "Text to encrypt:"
        case .vietnamese:
            return "Text cần mã hóa:"
        }
    }
    
    var encryptButton: String {
        switch currentLanguage {
        case .english:
            return "Encrypt"
        case .vietnamese:
            return "Mã Hóa"
        }
    }
    
    var encryptFileButton: String {
        switch currentLanguage {
        case .english:
            return "Encrypt File"
        case .vietnamese:
            return "Mã Hóa File"
        }
    }
    
    var encryptingText: String {
        switch currentLanguage {
        case .english:
            return "Encrypting..."
        case .vietnamese:
            return "Đang mã hóa..."
        }
    }
    
    var textDecryptionTitle: String {
        switch currentLanguage {
        case .english:
            return "Text Decryption"
        case .vietnamese:
            return "Giải Mã Text"
        }
    }
    
    var encryptedText: String {
        switch currentLanguage {
        case .english:
            return "Encrypted text:"
        case .vietnamese:
            return "Text đã mã hóa:"
        }
    }
    
    var decryptedText: String {
        switch currentLanguage {
        case .english:
            return "Decrypted text:"
        case .vietnamese:
            return "Text đã giải mã:"
        }
    }
    
    var decryptButton: String {
        switch currentLanguage {
        case .english:
            return "Decrypt"
        case .vietnamese:
            return "Giải Mã"
        }
    }
    
    var decryptFileButton: String {
        switch currentLanguage {
        case .english:
            return "Decrypt File"
        case .vietnamese:
            return "Giải Mã File"
        }
    }
    
    var decryptingText: String {
        switch currentLanguage {
        case .english:
            return "Decrypting..."
        case .vietnamese:
            return "Đang giải mã..."
        }
    }
    
    var copyButton: String {
        switch currentLanguage {
        case .english:
            return "Copy"
        case .vietnamese:
            return "Sao Chép"
        }
    }
    
    var copiedAlert: String {
        switch currentLanguage {
        case .english:
            return "Copied to clipboard!"
        case .vietnamese:
            return "Đã sao chép vào clipboard!"
        }
    }
    
    // MARK: - File Crypto Strings
    var fileCryptoTitle: String {
        switch currentLanguage {
        case .english:
            return "File Encryption & Decryption"
        case .vietnamese:
            return "Mã Hóa & Giải Mã File"
        }
    }
    
    var fileCryptoDescription: String {
        switch currentLanguage {
        case .english:
            return "Use hashcode to securely encrypt and decrypt files"
        case .vietnamese:
            return "Sử dụng hashcode để mã hóa và giải mã file an toàn"
        }
    }
    
    var fileEncryptionTitle: String {
        switch currentLanguage {
        case .english:
            return "File Encryption"
        case .vietnamese:
            return "Mã Hóa File"
        }
    }
    
    var selectFile: String {
        switch currentLanguage {
        case .english:
            return "Select File"
        case .vietnamese:
            return "Chọn File"
        }
    }
    
    var selectFileToEncrypt: String {
        switch currentLanguage {
        case .english:
            return "Select File to Encrypt"
        case .vietnamese:
            return "Chọn File để Mã Hóa"
        }
    }
    
    var selectFromDocuments: String {
        switch currentLanguage {
        case .english:
            return "Select from Documents"
        case .vietnamese:
            return "Chọn từ Documents"
        }
    }
    
    var noFileSelected: String {
        switch currentLanguage {
        case .english:
            return "No file selected"
        case .vietnamese:
            return "Chưa chọn file"
        }
    }
    
    var fileInfo: String {
        switch currentLanguage {
        case .english:
            return "File Information"
        case .vietnamese:
            return "Thông Tin File"
        }
    }
    
    var fileName: String {
        switch currentLanguage {
        case .english:
            return "File Name:"
        case .vietnamese:
            return "Tên File:"
        }
    }
    
    var fileSize: String {
        switch currentLanguage {
        case .english:
            return "File Size:"
        case .vietnamese:
            return "Kích Thước:"
        }
    }
    
    var fileSelected: String {
        switch currentLanguage {
        case .english:
            return "Selected File:"
        case .vietnamese:
            return "File đã chọn:"
        }
    }
    
    var fileDecryptionTitle: String {
        switch currentLanguage {
        case .english:
            return "File Decryption"
        case .vietnamese:
            return "Giải Mã File"
        }
    }
    
    var selectEncryptedFileDescription: String {
        switch currentLanguage {
        case .english:
            return "Select encrypted file:"
        case .vietnamese:
            return "Chọn file đã mã hóa:"
        }
    }
    
    var infoTitle: String {
        switch currentLanguage {
        case .english:
            return "Information"
        case .vietnamese:
            return "Thông Tin"
        }
    }
    
    var encryptedFileInfo: String {
        switch currentLanguage {
        case .english:
            return "Encrypted files will be saved in Documents"
        case .vietnamese:
            return "File đã mã hóa sẽ được lưu trong Documents"
        }
    }
    
    var aes256Info: String {
        switch currentLanguage {
        case .english:
            return "Uses AES-256 encryption"
        case .vietnamese:
            return "Sử dụng AES-256 encryption"
        }
    }
    
    var offlineInfo: String {
        switch currentLanguage {
        case .english:
            return "Works offline, no internet required"
        case .vietnamese:
            return "Hoạt động offline, không cần internet"
        }
    }
    
    var selectEncryptedFile: String {
        switch currentLanguage {
        case .english:
            return "Select Encrypted File"
        case .vietnamese:
            return "Chọn File Đã Mã Hóa"
        }
    }
    
    var noEncryptedFileSelected: String {
        switch currentLanguage {
        case .english:
            return "No encrypted file selected"
        case .vietnamese:
            return "Chưa chọn file đã mã hóa"
        }
    }
    
    // MARK: - Success Messages
    var encryptionSuccess: String {
        switch currentLanguage {
        case .english:
            return "File encrypted successfully and saved at:"
        case .vietnamese:
            return "File đã được mã hóa thành công và lưu tại:"
        }
    }
    
    var decryptionSuccess: String {
        switch currentLanguage {
        case .english:
            return "File decrypted successfully and saved at:"
        case .vietnamese:
            return "File đã được giải mã thành công và lưu tại:"
        }
    }
    
    // MARK: - Error Messages
    var hashcodeEmpty: String {
        switch currentLanguage {
        case .english:
            return "Please enter hashcode"
        case .vietnamese:
            return "Vui lòng nhập hashcode"
        }
    }
    
    var textEmpty: String {
        switch currentLanguage {
        case .english:
            return "Please enter text to encrypt"
        case .vietnamese:
            return "Vui lòng nhập text để mã hóa"
        }
    }
    
    var fileNotSelected: String {
        switch currentLanguage {
        case .english:
            return "Please select a file"
        case .vietnamese:
            return "Vui lòng chọn file"
        }
    }
    
    var encryptionError: String {
        switch currentLanguage {
        case .english:
            return "Encryption error:"
        case .vietnamese:
            return "Lỗi mã hóa:"
        }
    }
    
    var decryptionError: String {
        switch currentLanguage {
        case .english:
            return "Decryption error:"
        case .vietnamese:
            return "Lỗi giải mã:"
        }
    }
    
    var textDecryptionError: String {
        switch currentLanguage {
        case .english:
            return "Cannot decrypt text. Please check:\n\n• Is the hashcode correct?\n• Is the encrypted text valid?\n• Is the text corrupted?"
        case .vietnamese:
            return "Không thể giải mã text. Vui lòng kiểm tra:\n\n• Hashcode có đúng không?\n• Text đã mã hóa có hợp lệ không?\n• Text có bị hỏng không?"
        }
    }
    
    var fileDecryptionError: String {
        switch currentLanguage {
        case .english:
            return "Cannot decrypt file. Please check:\n\n• Is the hashcode correct?\n• Is the encrypted file valid?\n• Is the file corrupted?"
        case .vietnamese:
            return "Không thể giải mã file. Vui lòng kiểm tra:\n\n• Hashcode có đúng không?\n• File đã mã hóa có hợp lệ không?\n• File có bị hỏng không?"
        }
    }
    
    // MARK: - Tab Names
    var textCryptoTab: String {
        switch currentLanguage {
        case .english:
            return "Text Crypto"
        case .vietnamese:
            return "Mã Hóa Text"
        }
    }
    
    var fileCryptoTab: String {
        switch currentLanguage {
        case .english:
            return "File Crypto"
        case .vietnamese:
            return "Mã Hóa File"
        }
    }
    
    var aboutTab: String {
        switch currentLanguage {
        case .english:
            return "About"
        case .vietnamese:
            return "Thông Tin"
        }
    }
    
    var about: String {
        switch currentLanguage {
        case .english:
            return "About"
        case .vietnamese:
            return "Thông Tin"
        }
    }
    
    var versionInfo: String {
        switch currentLanguage {
        case .english:
            return "Version Information"
        case .vietnamese:
            return "Thông Tin Phiên Bản"
        }
    }
    
    var version: String {
        switch currentLanguage {
        case .english:
            return "Version"
        case .vietnamese:
            return "Phiên bản"
        }
    }
    
    var build: String {
        switch currentLanguage {
        case .english:
            return "Build"
        case .vietnamese:
            return "Build"
        }
    }
    
    var developer: String {
        switch currentLanguage {
        case .english:
            return "Developer"
        case .vietnamese:
            return "Nhà Phát Triển"
        }
    }
    
    var website: String {
        switch currentLanguage {
        case .english:
            return "Website"
        case .vietnamese:
            return "Trang Web"
        }
    }
    
    var features: String {
        switch currentLanguage {
        case .english:
            return "Features"
        case .vietnamese:
            return "Tính Năng"
        }
    }
    
    var secureEncryption: String {
        switch currentLanguage {
        case .english:
            return "Secure Encryption"
        case .vietnamese:
            return "Mã Hóa An Toàn"
        }
    }
    
    var secureEncryptionDesc: String {
        switch currentLanguage {
        case .english:
            return "Uses AES-256 encryption for maximum security"
        case .vietnamese:
            return "Sử dụng mã hóa AES-256 để bảo mật tối đa"
        }
    }
    
    var fileSupport: String {
        switch currentLanguage {
        case .english:
            return "File Support"
        case .vietnamese:
            return "Hỗ Trợ File"
        }
    }
    
    var fileSupportDesc: String {
        switch currentLanguage {
        case .english:
            return "Encrypt and decrypt any type of file"
        case .vietnamese:
            return "Mã hóa và giải mã mọi loại file"
        }
    }
    
    var offlineMode: String {
        switch currentLanguage {
        case .english:
            return "Offline Mode"
        case .vietnamese:
            return "Chế Độ Offline"
        }
    }
    
    var offlineModeDesc: String {
        switch currentLanguage {
        case .english:
            return "Works completely offline, no internet required"
        case .vietnamese:
            return "Hoạt động hoàn toàn offline, không cần internet"
        }
    }
    
    var hashcodeBased: String {
        switch currentLanguage {
        case .english:
            return "Hashcode Based"
        case .vietnamese:
            return "Dựa Trên Hashcode"
        }
    }
    
    var hashcodeBasedDesc: String {
        switch currentLanguage {
        case .english:
            return "Use your own hashcode for encryption keys"
        case .vietnamese:
            return "Sử dụng hashcode của bạn để tạo khóa mã hóa"
        }
    }
    
    var allRightsReserved: String {
        switch currentLanguage {
        case .english:
            return "All rights reserved"
        case .vietnamese:
            return "Bảo lưu mọi quyền"
        }
    }
    
    // MARK: - Error Messages
    var textAndHashcodeEmpty: String {
        switch currentLanguage {
        case .english:
            return "Please enter text and hashcode"
        case .vietnamese:
            return "Vui lòng nhập text và hashcode"
        }
    }
    
    var encryptedTextAndHashcodeEmpty: String {
        switch currentLanguage {
        case .english:
            return "Please enter encrypted text and hashcode"
        case .vietnamese:
            return "Vui lòng nhập text đã mã hóa và hashcode"
        }
    }
    
    var invalidEncryptedText: String {
        switch currentLanguage {
        case .english:
            return "Invalid encrypted text"
        case .vietnamese:
            return "Text đã mã hóa không hợp lệ"
        }
    }
    
    var fileEncryptionError: String {
        switch currentLanguage {
        case .english:
            return "File encryption error:"
        case .vietnamese:
            return "Lỗi mã hóa file:"
        }
    }
    
    var fileDecryptionErrorShort: String {
        switch currentLanguage {
        case .english:
            return "File decryption error:"
        case .vietnamese:
            return "Lỗi giải mã file:"
        }
    }
    
    var cryptoErrorEncryptionFailed: String {
        switch currentLanguage {
        case .english:
            return "Failed to encrypt data"
        case .vietnamese:
            return "Không thể mã hóa dữ liệu"
        }
    }
    
    var cryptoErrorDecryptionFailed: String {
        switch currentLanguage {
        case .english:
            return "Failed to decrypt data"
        case .vietnamese:
            return "Không thể giải mã dữ liệu"
        }
    }
    
    // MARK: - Alert Titles
    var success: String {
        switch currentLanguage {
        case .english:
            return "Success"
        case .vietnamese:
            return "Thành công"
        }
    }
    
    var error: String {
        switch currentLanguage {
        case .english:
            return "Error"
        case .vietnamese:
            return "Lỗi"
        }
    }
    
    var fileDecryptionErrorTitle: String {
        switch currentLanguage {
        case .english:
            return "File Decryption Error"
        case .vietnamese:
            return "Lỗi Giải Mã File"
        }
    }
    
    var encryptedFileSelected: String {
        switch currentLanguage {
        case .english:
            return "Encrypted file selected:"
        case .vietnamese:
            return "File đã mã hóa:"
        }
    }
    
    var encryptedTextResult: String {
        switch currentLanguage {
        case .english:
            return "Encrypted text:"
        case .vietnamese:
            return "Text đã mã hóa:"
        }
    }
}
