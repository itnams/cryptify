# FileLock Secure - iOS Encryption App
# FileLock Secure - Ứng dụng Mã hóa iOS

<div align="center">
  <img src="assets/app-overview.png" alt="FileLock Secure App Overview" width="800"/>
  <p><em>Modern iOS encryption app with beautiful glassmorphism UI</em></p>
</div>

[English](#english) | [Tiếng Việt](#tiếng-việt)

---

## 🇺🇸 English

### 🔐 **About FileLock Secure**
FileLock Secure is a modern, offline iOS application for encrypting and decrypting text and files using hashcode-based encryption. Built with SwiftUI, it features a beautiful, animated interface with full localization support.

### ✨ **Key Features**

#### **🔐 Text Encryption**
<div align="center">
  <img src="assets/text-crypto.png" alt="Text Crypto Interface" width="400"/>
  <p><em>Modern text encryption interface with glassmorphism design</em></p>
</div>

- Hashcode-based key generation for secure encryption
- AES-256 encryption with random IV generation
- Base64 encoded output for easy sharing
- Copy encrypted text to clipboard
- Modern, animated UI with glassmorphism effects

#### **📁 File Encryption**
<div align="center">
  <img src="assets/file-crypto.png" alt="File Crypto Interface" width="400"/>
  <p><em>File encryption interface with modern gradient buttons</em></p>
</div>

- Support for all file types (documents, images, videos, archives)
- Encrypted files get `.nael` extension
- Files are saved in the same directory as the original
- Secure file handling with proper error management

#### **🌍 Localization**
- First-time language selection (English/Vietnamese)
- Full app localization in both languages
- Dynamic language switching
- Culturally appropriate UI elements

#### **🎨 Modern UI/UX**
<div align="center">
  <img src="assets/about-tab.png" alt="About Tab Interface" width="400"/>
  <p><em>About tab showcasing modern card design and information layout</em></p>
</div>

- Beautiful splash screen with app logo
- Custom animated tab bar
- Glassmorphism design elements
- Smooth animations and transitions
- Gradient backgrounds and modern typography

#### **🛡️ Security Features**
- AES-256 encryption algorithm
- SHA-256 key derivation from hashcode
- Random Initialization Vector (IV) for each encryption
- Completely offline operation
- No data sent to external servers

### 📱 **App Structure**

- **SplashView**: Animated welcome screen with app branding
- **LanguageSelectionView**: First-time language choice
- **ContentView**: Main tab-based interface
- **TextCryptoView**: Text encryption/decryption interface
- **FileCryptoView**: File encryption/decryption interface
- **AboutView**: App information and developer details

### 🚀 **Getting Started**

1. **Clone the repository**
   ```bash
   git clone https://github.com/itnams/FileLock Secure.git
   cd FileLock Secure
   ```

2. **Open in Xcode**
   - Open `FileLock Secure.xcodeproj`
   - Select your target device or simulator
   - Build and run (⌘+R)

3. **First Launch**
   - App shows splash screen with version info
   - Choose your preferred language
   - Start encrypting/decrypting!

### 💻 **System Requirements**

- **iOS**: 15.0+
- **Xcode**: 14.0+
- **Swift**: 5.7+
- **Deployment Target**: iOS 15.0+

### 🏗️ **Architecture**

- **SwiftUI**: Modern declarative UI framework
- **CryptoKit**: Apple's cryptographic framework
- **CommonCrypto**: AES encryption/decryption
- **LocalizationManager**: Singleton for language management
- **CryptoManager**: Core encryption logic

### 🔧 **Technical Details**

- **Encryption**: AES-256-CBC with random IV
- **Key Derivation**: SHA-256 hash of user-provided hashcode
- **File Handling**: UIDocumentPicker for file selection
- **Data Persistence**: UserDefaults for language preferences
- **Error Handling**: Comprehensive error management with localized messages

---

## 🇻🇳 Tiếng Việt

### 🔐 **Giới thiệu FileLock Secure**
FileLock Secure là ứng dụng iOS hiện đại, hoạt động offline để mã hóa và giải mã text và file sử dụng mã hóa dựa trên hashcode. Được xây dựng bằng SwiftUI, ứng dụng có giao diện đẹp mắt, hoạt ảnh với hỗ trợ đa ngôn ngữ đầy đủ.

### ✨ **Tính năng chính**

#### **🔐 Mã hóa Text**
- Tạo khóa mã hóa dựa trên hashcode để bảo mật
- Mã hóa AES-256 với IV ngẫu nhiên
- Kết quả mã hóa dạng Base64 dễ chia sẻ
- Sao chép text đã mã hóa vào clipboard
- Giao diện hiện đại, hoạt ảnh với hiệu ứng glassmorphism

#### **📁 Mã hóa File**
- Hỗ trợ tất cả loại file (tài liệu, hình ảnh, video, archive)
- File được mã hóa có đuôi `.nael`
- File được lưu cùng thư mục với file gốc
- Xử lý file an toàn với quản lý lỗi phù hợp

#### **🌍 Đa ngôn ngữ**
- Chọn ngôn ngữ lần đầu (Tiếng Anh/Tiếng Việt)
- Đa ngôn ngữ đầy đủ cho toàn bộ ứng dụng
- Chuyển đổi ngôn ngữ động
- Giao diện phù hợp văn hóa

#### **🎨 Giao diện hiện đại**
- Màn hình splash đẹp mắt với logo ứng dụng
- Thanh tab tùy chỉnh có hoạt ảnh
- Thiết kế glassmorphism
- Hoạt ảnh mượt mà và chuyển cảnh
- Nền gradient và typography hiện đại

#### **🛡️ Tính năng bảo mật**
- Thuật toán mã hóa AES-256
- Tạo khóa SHA-256 từ hashcode
- Vector khởi tạo (IV) ngẫu nhiên cho mỗi lần mã hóa
- Hoạt động hoàn toàn offline
- Không gửi dữ liệu lên server bên ngoài

### 📱 **Cấu trúc ứng dụng**

- **SplashView**: Màn hình chào mừng có hoạt ảnh với thương hiệu ứng dụng
- **LanguageSelectionView**: Chọn ngôn ngữ lần đầu
- **ContentView**: Giao diện chính dựa trên tab
- **TextCryptoView**: Giao diện mã hóa/giải mã text
- **FileCryptoView**: Giao diện mã hóa/giải mã file
- **AboutView**: Thông tin ứng dụng và chi tiết nhà phát triển

### 🚀 **Bắt đầu sử dụng**

1. **Clone repository**
   ```bash
   git clone https://github.com/itnams/FileLock Secure.git
   cd FileLock Secure
   ```

2. **Mở trong Xcode**
   - Mở `FileLock Secure.xcodeproj`
   - Chọn thiết bị đích hoặc simulator
   - Build và chạy (⌘+R)

3. **Lần đầu khởi chạy**
   - Ứng dụng hiển thị màn hình splash với thông tin phiên bản
   - Chọn ngôn ngữ ưa thích
   - Bắt đầu mã hóa/giải mã!

### 💻 **Yêu cầu hệ thống**

- **iOS**: 15.0+
- **Xcode**: 14.0+
- **Swift**: 5.7+
- **Deployment Target**: iOS 15.0+

### 🏗️ **Kiến trúc**

- **SwiftUI**: Framework UI khai báo hiện đại
- **CryptoKit**: Framework mật mã của Apple
- **CommonCrypto**: Mã hóa/giải mã AES
- **LocalizationManager**: Singleton quản lý ngôn ngữ
- **CryptoManager**: Logic mã hóa cốt lõi

### 🔧 **Chi tiết kỹ thuật**

- **Mã hóa**: AES-256-CBC với IV ngẫu nhiên
- **Tạo khóa**: Hash SHA-256 của hashcode người dùng cung cấp
- **Xử lý file**: UIDocumentPicker để chọn file
- **Lưu trữ dữ liệu**: UserDefaults cho tùy chọn ngôn ngữ
- **Xử lý lỗi**: Quản lý lỗi toàn diện với tin nhắn đa ngôn ngữ

---

## 📋 **Usage Examples / Ví dụ sử dụng**

### 🔐 **Text Encryption / Mã hóa Text**

**English:**
1. Enter your hashcode (e.g., "mysecret123")
2. Type text to encrypt (e.g., "Hello World")
3. Tap "Encrypt" button
4. Copy encrypted result to clipboard

**Tiếng Việt:**
1. Nhập hashcode của bạn (ví dụ: "mysecret123")
2. Gõ text cần mã hóa (ví dụ: "Xin chào")
3. Nhấn nút "Mã Hóa"
4. Sao chép kết quả đã mã hóa vào clipboard

### 📁 **File Encryption / Mã hóa File**

**English:**
1. Enter your hashcode
2. Select file to encrypt
3. Tap "Encrypt File"

**Tiếng Việt:**
1. Nhập hashcode của bạn
2. Chọn file cần mã hóa
3. Nhấn "Mã Hóa File"

---

## 🤝 **Contributing / Đóng góp**

We welcome contributions! Please feel free to submit issues and pull requests.

Chúng tôi hoan nghênh sự đóng góp! Vui lòng gửi issues và pull requests.

## 📄 **License / Giấy phép**

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

Dự án này được cấp phép theo MIT License - xem file [LICENSE](LICENSE) để biết thêm chi tiết.

## 👨‍💻 **Developer / Nhà phát triển**

**Nael Nguyen** - [naelnguyen.dev](https://naelnguyen.dev)

---

## 🔗 **Links / Liên kết**

- **Website**: [naelnguyen.dev](https://naelnguyen.dev)
- **GitHub**: [github.com/itnams/FileLock Secure](https://github.com/itnams/FileLock Secure)
- **Issues**: [GitHub Issues](https://github.com/itnams/FileLock Secure/issues)

---

*Made with ❤️ using SwiftUI*
*Được tạo với ❤️ bằng SwiftUI*
