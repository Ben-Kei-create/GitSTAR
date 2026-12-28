# GitSTAR — App Store メタデータ

申請時に App Store Connect へ転記する文案です。  
サポート / プライバシーの URL は 2026-12-28 時点で公開済みです。

---

## 基本情報

| 項目 | 値 |
| --- | --- |
| 名前（日本語） | GitSTAR |
| Name (English) | GitSTAR |
| バンドル ID | `com.fumiakiMogi777.gitStar` |
| SKU（案） | `gitstar-ios` |
| バージョン | 1.0 |
| ビルド | 1 |
| プライマリ言語 | 日本語 |
| カテゴリ（プライマリ） | ゲーム > ロールプレイング |
| カテゴリ（セカンダリ） | 教育 |
| 価格 | 無料 |
| 年齢制限 | 4+ |
| 著作権 | 2026 GiveTex |
| 対応 | iPhone / iPad、iOS 17.0 以降 |
| 暗号化 | `ITSAppUsesNonExemptEncryption = NO`（独自の非免除暗号なし） |

---

## 日本語

### サブタイトル（30文字以内）

```
物語で学ぶGitコマンド
```

### プロモーションテキスト（170文字以内）

```
記録が消えた村で、会話を読み、Gitコマンドを打ちながら物語を進めます。git init から branch、revert、reflog まで、遊びながら基本が身につく学習アドベンチャーです。
```

### キーワード（100文字以内・カンマ区切り、スペースなし）

```
Git,Git入門,コマンド,プログラミング,学習,ブランチ,コミット,バージョン管理,初心者,教育
```

### 説明

```
GitSTARは、Gitを物語で学ぶiPhone / iPad向けの学習アドベンチャーです。

記録が失われた村「Gitia」で、主人公は小さな精霊コミたちと出会い、コマンドをひとつずつ覚えて歴史を紡ぎ直します。会話を読み、画面のキーボードでコマンドを入力し、ミッションをクリアすると次の章へ進みます。

【学べること】
・ひとり開発の基本：git init / status / add / commit / log / push
・チーム入門：branch / checkout / switch / merge / pull
・実戦：diff / stash / コンフリクト解消
・緊急対応：revert / reset / reflog
・熟練の技：rebase / cherry-pick / tag
・チームリード：blame / bisect / 高度な log / .gitignore

【特徴】
・全6章（Arc 1〜6）。章クリア後にコマンドのおさらいカードが出ます
・上半分に街の記録UI、下半分に会話とミッション
・セーブは端末内。アカウント登録は不要です
・広告なし、アプリ内課金なし
・オフラインで遊べます

【こんな人に】
・Gitをこれから始める人
・コマンドの意味を物語でつかみたい人
・授業や独学の補助教材を探している人

本アプリは実際のGitリポジトリを操作しません。学習用のシミュレーションです。

GitSTARは独立した教育アプリです。Software Freedom ConservancyおよびGitHubとは関係ありません。GitはSoftware Freedom Conservancyの商標です。GitHubはGitHub, Inc.の商標です。

サポート：https://www.givetex.org/apps/gitstar/support/
プライバシーポリシー：https://www.givetex.org/apps/gitstar/privacy/
```

### サポート URL

```
https://www.givetex.org/apps/gitstar/support/
```

### マーケティング URL

```
https://www.givetex.org/apps/gitstar/
```

### プライバシーポリシー URL

```
https://www.givetex.org/apps/gitstar/privacy/
```

---

## English（任意・補助）

### Subtitle

```
Learn Git through story
```

### Promotional Text

```
Read the story, type Git commands, and restore a village that lost its history. A learning adventure from git init to branch, revert, and reflog.
```

### Keywords

```
Git,learn Git,commands,programming,branch,commit,version control,beginner,education
```

### Description

```
GitSTAR is a story-driven Git learning adventure for iPhone and iPad.

In Gitia, a village whose records were lost, you meet Komi and the villagers, type Git commands, and rebuild history one mission at a time.

You will practice:
- Solo basics: git init, status, add, commit, log, push
- Team basics: branch, checkout, switch, merge, pull
- Daily teamwork: diff, stash, conflict resolution
- Recovery: revert, reset, reflog
- History editing: rebase, cherry-pick, tag
- Investigation: blame, bisect, advanced log, .gitignore

Features:
- Six story arcs with command review cards
- On-device save data, no account required
- No ads and no in-app purchases
- Playable offline

GitSTAR is a learning simulation. It does not operate a real Git repository.

GitSTAR is an independent educational app and is not affiliated with the Software Freedom Conservancy or GitHub. Git is a trademark of the Software Freedom Conservancy. GitHub is a trademark of GitHub, Inc.

Support: https://www.givetex.org/apps/gitstar/support/
Privacy Policy: https://www.givetex.org/apps/gitstar/privacy/
```

---

## App のプライバシー（チェックリスト）

App Store Connect の「App のプライバシー」では、次の回答を想定しています。

| 質問 | 回答 |
| --- | --- |
| データの収集 | **いいえ、このアプリからデータを収集しません** |
| トラッキング | なし |
| 第三者広告 | なし（AdMob / ATT / SKAdNetwork は未使用） |
| アカウント | なし |
| 位置情報・連絡先・写真・マイク | 未使用 |
| 解析 SDK | なし |
| 端末内保存 | 章とエピソードの進行だけを `UserDefaults` に保存。開発者サーバーへは送りません |

Privacy Manifest（`PrivacyInfo.xcprivacy`）:

- `NSPrivacyTracking` = false
- 収集データ型 = なし
- Required Reason API: `UserDefaults`（理由 `CA92.1`）— アプリ自身のセーブ専用

---

## App Review メモ（審査担当向け）

```
GitSTAR is a free, offline Git learning adventure. No login is required.

How to review:
1. Launch the app and tap START.
2. Tap ニューゲーム (New Game).
3. Read the dialogue, then type the requested Git command with the on-screen keyboard (example: git init). Shortcut chips above the keyboard fill the command.
4. Continue through the missions. Progress is saved automatically on device.
5. Support and Privacy Policy links are on the title screen:
   Support: https://www.givetex.org/apps/gitstar/support/
   Privacy: https://www.givetex.org/apps/gitstar/privacy/

The app does not use ads, tracking, or in-app purchases.
A debug-only prototype button is compiled out of Release / Archive builds.

GitSTAR is an independent educational app and is not affiliated with the Software Freedom Conservancy or GitHub.

Contact: https://www.givetex.org/contact/
```

日本語メモ:

```
ログイン不要の無料学習アプリです。START → ニューゲーム → 会話を読み、画面キーボードで git init などを入力してください。サポートとプライバシーポリシーはタイトル画面下部にあります。広告・トラッキング・課金はありません。Archive ビルドでは開発用プロトタイプボタンは表示されません。
```

---

## スクリーンショット

iPad 対応（`TARGETED_DEVICE_FAMILY = 1,2`）のため、次が必要です。

- iPhone 6.9 インチ（必須）
- iPad 13 インチ（必須）

推奨カット:

1. タイトル（GitSTAR ロゴ）
2. 会話画面
3. コマンド入力ミッション
4. 街の記録 UI（コミットグラフ）
5. Arc クリア後のおさらいカード

---

## 広告 / ATT / 課金

このバージョンでは広告・ATT・SKAdNetwork・StoreKit を使っていません。差し替えるテスト広告 ID はありません。
