//
//  LoginView.swift
//  LocalizedLogin
//
//  Created by 小幡綾加 on 8/29/25.
//

import SwiftUI

public struct LoginView: View {
    private let providers: [AuthProvider]
    // ログインアクションを外部（Exampleアプリ）に伝えるためのクロージャ
    private let onProviderTapped: (AuthProvider) -> Void

    // パッケージ外部から利用できるように public init を定義
    // テスト用にロケールを指定可能にする
    public init(locale: Locale = .current, onProviderTapped: @escaping (AuthProvider) -> Void) {
        let manager = LocaleManager(locale: locale)
        self.providers = manager.preferredProviders()
        self.onProviderTapped = onProviderTapped
    }

    public var body: some View {
        VStack(spacing: 16) {
            // preferredProviders() で取得したリストに基づきボタンを生成
            ForEach(providers) { provider in
                Button(action: {
                    onProviderTapped(provider)
                }) {
                    HStack {
                        Image(systemName: provider.iconName)
                            .font(.title3)
                        Text(provider.displayName)
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(provider.brandColor)
                    .foregroundColor(provider.foregroundColor)
                    .cornerRadius(10)
                }
            }
        }
        .padding()
    }
}

// プレビューで異なるロケールの表示を確認
#Preview("Japan") {
    LoginView(locale: Locale(identifier: "ja_JP")) { provider in
        print("Preview Login: \(provider.rawValue)")
    }
}

#Preview("Korea") {
    LoginView(locale: Locale(identifier: "ko_KR")) { provider in
        print("Preview Login: \(provider.rawValue)")
    }
}

#Preview("USA") {
    LoginView(locale: Locale(identifier: "en_US")) { provider in
        print("Preview Login: \(provider.rawValue)")
    }
}
