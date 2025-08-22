//
//  ContentView.swift
//  FileLock Secure
//
//  Created by Nam Nguyễn on 17/8/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var localizationManager = LocalizationManager.shared
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.1),
                    Color.purple.opacity(0.05),
                    Color.blue.opacity(0.1)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Custom Tab Content
                TabView(selection: $selectedTab) {
                    TextCryptoView()
                        .tag(0)
                    
                    FileCryptoView()
                        .tag(1)
                    
                    AboutView()
                        .tag(2)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // Custom Tab Bar
                CustomTabBar(
                    selectedTab: $selectedTab,
                    localizationManager: localizationManager
                )
            }
        }
        .onAppear {
            // Cấu hình giao diện
            UINavigationBar.appearance().largeTitleTextAttributes = [
                .foregroundColor: UIColor.systemBlue
            ]
            UINavigationBar.appearance().titleTextAttributes = [
                .foregroundColor: UIColor.systemBlue
            ]
        }
    }
}

// MARK: - Custom Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: Int
    let localizationManager: LocalizationManager
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<3) { index in
                CustomTabItem(
                    icon: getIcon(for: index),
                    title: getTitle(for: index),
                    isSelected: selectedTab == index,
                    onTap: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            selectedTab = index
                        }
                    }
                )
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 6)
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
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 16)
        .padding(.bottom, 8)
    }
    
    private func getIcon(for index: Int) -> String {
        switch index {
        case 0: return "lock.shield.fill"
        case 1: return "doc.fill"
        case 2: return "info.circle.fill"
        default: return "circle"
        }
    }
    
    private func getTitle(for index: Int) -> String {
        switch index {
        case 0: return localizationManager.textCryptoTab
        case 1: return localizationManager.fileCryptoTab
        case 2: return localizationManager.aboutTab
        default: return ""
        }
    }
}

// MARK: - Custom Tab Item
struct CustomTabItem: View {
    let icon: String
    let title: String
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 4) {
                // Icon với animation
                ZStack {
                    if isSelected {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 32, height: 32)
                            .scaleEffect(isSelected ? 1.0 : 0.8)
                            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
                    }
                    
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(isSelected ? .white : .secondary)
                        .scaleEffect(isSelected ? 1.1 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isSelected)
                }
                
                // Title
                Text(title)
                    .font(.caption2)
                    .fontWeight(isSelected ? .semibold : .medium)
                    .foregroundColor(isSelected ? .primary : .secondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ContentView()
}

#Preview {
    ContentView()
}
