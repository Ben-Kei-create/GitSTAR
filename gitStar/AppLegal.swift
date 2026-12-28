//
//  AppLegal.swift
//  gitStar
//
//  App Store 申請用の公開URLと商標表記。
//

import Foundation

enum AppLegal {
    static let supportURL = URL(string: "https://www.givetex.org/apps/gitstar/support/")!
    static let privacyURL = URL(string: "https://www.givetex.org/apps/gitstar/privacy/")!
    static let marketingURL = URL(string: "https://www.givetex.org/apps/gitstar/")!

    /// Git / GitHub は各権利者の商標。本アプリは独立した教育アプリ。
    static let trademarkNotice =
        "GitSTARは独立した教育アプリです。Software Freedom ConservancyおよびGitHubとは関係ありません。"
}
