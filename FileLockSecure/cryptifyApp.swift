//
//  FileLock SecureApp.swift
//  FileLock Secure
//
//  Created by Nam Nguyễn on 17/8/25.
//

import SwiftUI

@main
struct FileLockSecureApp: App {
    @State private var showSplash = true
    @State private var showLanguageSelection = false
    @AppStorage("hasSelectedLanguage") private var hasSelectedLanguage = false
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                if showSplash {
                    SplashView()
                        .onAppear {
                            // Cấu hình giao diện
                            UINavigationBar.appearance().largeTitleTextAttributes = [
                                .foregroundColor: UIColor.systemBlue
                            ]
                            UINavigationBar.appearance().titleTextAttributes = [
                                .foregroundColor: UIColor.systemBlue
                            ]
                        }
                        .onReceive(NotificationCenter.default.publisher(for: .splashDismissed)) { _ in
                            withAnimation(.easeInOut(duration: 0.5)) {
                                showSplash = false
                                if !hasSelectedLanguage {
                                    showLanguageSelection = true
                                }
                            }
                        }
                } else if showLanguageSelection {
                    LanguageSelectionView { language in
                        LocalizationManager.shared.setLanguage(language)
                        hasSelectedLanguage = true
                        withAnimation(.easeInOut(duration: 0.5)) {
                            showLanguageSelection = false
                        }
                    }
                    .transition(.opacity.combined(with: .scale))
                } else {
                    ContentView()
                        .transition(.opacity.combined(with: .scale))
                }
            }
            .animation(.easeInOut(duration: 0.5), value: showSplash)
            .animation(.easeInOut(duration: 0.5), value: showLanguageSelection)
        }
    }
}
