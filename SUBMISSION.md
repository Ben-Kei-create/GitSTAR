# GitSTAR — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- タイトル画面に出ていた開発用の「Arc 4 reflog プロトタイプ」ボタンを、リリース（Archive）では出ないように変更（デバッグ実行では今まで通り出ます）
- 仮アプリアイコン（1024px）と PrivacyInfo.xcprivacy（UserDefaults 利用の申告つき）を追加
- 表示名 GitSTAR・カテゴリ（ロールプレイング）・暗号化申告 NO を追加

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/GitSTAR.git && cd GitSTAR && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. Xcodeで直接開けます（XcodeGen不要）
3. `open gitStar.xcodeproj` → 実機かシミュレータで起動確認
4. 確認点：
- ニューゲーム→Arc 1 から会話とコマンド入力が進むか
- つづきから（セーブの復帰）
- Arc 3〜6 まで最後まで遊べるか（途中で止まる章がないか）
- Archive したビルドでタイトルにプロトタイプボタンが出ないこと
- iPadでの表示（iPad対応ONのため、iPadのスクリーンショットも必要）
5. Product > Archive → Distribute（バージョン 1.0 / ビルド 1、Bundle ID `com.fumiakiMogi777.gitStar`）

## 本人の作業として残っているもの
- App Store Connect でアプリ登録（Bundle ID 上記）
- サポートURL・プライバシーポリシーURL（GiveTeX に /apps/gitstar/ のページ案を別ブランチで用意、公開は確認後）
- iPhone 6.9インチと iPad 13インチのスクリーンショット
- アイコンは仮（絵文字ベース）
- Appのプライバシー：データ収集なし
