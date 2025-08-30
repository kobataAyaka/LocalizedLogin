//
//  AuthProvider.swift
//  LocalizedLogin
//
//  Created by 小幡綾加 on 8/29/25.
//

import Foundation
import SwiftUI

// 利用可能な認証方法を定義する列挙型
public enum AuthProvider: String, CaseIterable, Identifiable {
    // グローバル
    case google, apple, email

    // 日本市場
    case line, x, yahooJapan

    // 韓国市場
    case kakao, naver

    public var id: String { self.rawValue }

    // 表示名（フェーズ3でローカライズ対応します。まずは仮実装）
    public var displayName: String {
        switch self {
        case .google: return "Sign in with Google"
        case .apple: return "Sign in with Apple"
        case .line: return "LINEでログイン"
        case .x: return "Xでログイン"
        case .yahooJapan: return "Yahoo! JAPAN IDでログイン"
        case .kakao: return "Kakaoでログイン"
        case .naver: return "Naverでログイン"
        case .email: return "メールアドレスでログイン"
        }
    }

    //TODO: ブランドカラー（仮設定）
    public var brandColor: Color {
        switch self {
        case .google: return Color(red: 219/255, green: 68/255, blue: 55/255)
        case .apple, .x: return .black
        case .line: return Color(red: 0/255, green: 195/255, blue: 0/255)
        case .yahooJapan: return Color.red
        case .kakao: return Color(red: 254/255, green: 229/255, blue: 0/255)
        case .naver: return Color(red: 3/255, green: 199/255, blue: 90/255)
        case .email: return .gray
        }
    }

    // ボタンの文字色
    public var foregroundColor: Color {
        switch self {
        case .kakao: return .black // 黄色背景には黒文字
        default: return .white
        }
    }

    // アイコン名（SF Symbolsを仮で使用。実際にはカスタムアセットが必要です）
    public var iconName: String {
        switch self {
        case .apple: return "apple.logo"
        case .email: return "envelope.fill"
        default: return "person.crop.circle.badge"
        }
    }
}
