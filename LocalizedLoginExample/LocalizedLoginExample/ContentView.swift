//
//  ContentView.swift
//  LocalizedLoginExample
//
//  Created by 小幡綾加 on 8/29/25.
//

import SwiftUI
import LocalizedLogin // パッケージをインポート

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Welcome!")
                .font(.largeTitle)
                .padding(.bottom, 40)

            // パッケージのLoginViewを表示
            LoginView { provider in
                handleLogin(provider: provider)
            }
        }
    }

    // LoginViewから通知を受け取るメソッド
    func handleLogin(provider: AuthProvider) {
        // ここで将来的に認証処理を呼び出します
        print("Example App: Tapped \(provider.displayName)")
        // 例: switch provider { case .line: // LINE SDK呼び出し ... }
    }
}
