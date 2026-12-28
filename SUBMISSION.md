# GitSTAR — 申請前チェック

状態: App Store 申請用の準備ブランチ。**この Linux 環境では Xcode ビルドをしていません。** Mac でビルド・Archive してください。

## このブランチで直したこと

- 本番アプリアイコン（1024×1024、不透明 RGB）を `AppIcon.appiconset` に入れた
- デプロイターゲットを `26.4` から `17.0` に下げた（`@Observable` など iOS 17 API に合わせた）
- タイトル画面にサポート / プライバシーポリシーへのリンクと、Git / GitHub の非提携表記を追加した
- 最終章クリア後の「次のArcへ」が反応しない状態を直し、「タイトルへ」で戻れるようにした
- `git switch` のおさらいカードを追加した
- 開発言語を日本語にした
- `AppStore_Metadata.md` に申請文案をまとめた

既存のまま維持しているもの:

- リリース（Archive）では「Arc 4 reflog プロトタイプ」ボタンを出さない
- `PrivacyInfo.xcprivacy`（UserDefaults / `CA92.1`）
- 表示名 GitSTAR、暗号化申告 `ITSAppUsesNonExemptEncryption = NO`
- 広告・ATT・SKAdNetwork・アプリ内課金は未使用（差し替えるテスト広告 ID はない）

## 公開 URL（確認済み）

- サポート: https://www.givetex.org/apps/gitstar/support/
- プライバシーポリシー: https://www.givetex.org/apps/gitstar/privacy/
- 紹介ページ: https://www.givetex.org/apps/gitstar/

## Mac / Xcode での手順

1. この PR のブランチを取得する  
   `git fetch origin && git checkout cursor/app-store-release-prep-236f`
2. XcodeGen は不要。`open gitStar.xcodeproj`
3. Signing & Capabilities で Team `7R927F3U4V` と Bundle ID `com.fumiakiMogi777.gitStar` を確認する
4. 実機またはシミュレータで起動確認する
   - タイトルにサポート / プライバシーポリシーが出て、リンクが開くこと
   - ニューゲーム → Arc 1 から会話とコマンド入力が進むこと
   - つづきから（セーブの復帰）
   - Arc 3〜6 まで進めること
   - Arc 6 クリア後、「タイトルへ」でタイトルに戻ること
   - Archive したビルドでタイトルにプロトタイプボタンが出ないこと
   - iPad でもレイアウトが崩れないこと
5. Product > Archive → Distribute App
   - バージョン 1.0 / ビルド 1
   - Bundle ID `com.fumiakiMogi777.gitStar`

## App Store Connect で残っている作業

- アプリ登録（Bundle ID 上記）
- `AppStore_Metadata.md` の文案を転記する
- App のプライバシー: データ収集なし
- iPhone 6.9 インチと iPad 13 インチのスクリーンショット
- 審査メモに `AppStore_Metadata.md` の App Review メモを貼る
