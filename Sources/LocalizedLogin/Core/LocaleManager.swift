//
//  LocaleManager.swift
//  LocalizedLogin
//
//  Created by 小幡綾加 on 8/29/25.
//

import Foundation

public struct LocaleManager {
    // テストやプレビューのために、外部からロケールを注入できるように設計
    private let locale: Locale

    // デフォルトではデバイスの現在のロケールを使用
    public init(locale: Locale = .current) {
        self.locale = locale
    }

    // 現在のロケールに基づいて推奨されるプロバイダリストを返す
    public func preferredProviders() -> [AuthProvider] {
        // ロケールの地域コードを取得 (例: "JP", "KR", "US")
        // プラットフォーム間の互換性を考慮した取得方法
        let regionCode: String?
        if #available(iOS 16, macOS 13, *) {
            // iOS 16以降の新しいAPI
            regionCode = locale.region?.identifier
        } else {
            // それ以前のAPI
            regionCode = locale.regionCode
        }

        // 地域コードに基づいてリストを決定
        switch regionCode {
        case "JP":
            return [.line, .yahooJapan, .x, .google, .apple, .email]
        case "KR":
            return [.kakao, .naver, .google, .apple, .email]
        // case "US":
        //     return [...]
        default:
            // その他の地域向けのデフォルトリスト
            return [.google, .apple, .email]
        }
    }
}
