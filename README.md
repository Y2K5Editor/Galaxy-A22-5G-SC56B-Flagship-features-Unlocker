# SC56B Flagship Feature

Galaxy A22 5G **SC-56B**（docomo版）の純正One UIで、フラッグシップ機向けに
隠されている機能を `floating_feature.xml` のタグで有効化するMagiskモジュールです。

> A Magisk module that enables hidden flagship features (screen recorder,
> advanced screenshot edit, Game Launcher, Dolby game profile, battery
> health settings, HighEnd launcher animation) on the Galaxy A22 5G
> SC-56B stock One UI, by bind-mounting a modified copy of
> `floating_feature.xml` at boot. The stock file is never modified.

## Features / 有効化できる機能

### English

- **Screen Recorder** — unlocks Samsung's built-in screen recorder tile in Quick Settings (verified on SC-56B)
- **Recorder menu cleanup** — hides the PiP (front-camera overlay) item from the recorder options
- **Advanced screenshot editing** — enables the advanced edit toolbar after taking a screenshot
- **Game Launcher** — enables Game Launcher by default in the app drawer
- **Dolby game profile** — enables Dolby Atmos game profile / default-on in games
- **Battery health settings (BSOH)** — enables battery state-of-health settings
- **HighEnd launcher animation** — flagship-style One UI Home animations
- **Processing speed (performance mode)** — adds Settings > Processing speed (Optimized / High / Maximum), verified on SC-56B with v1.7

Verified on real hardware with v1.5, except Game Launcher: on One UI 5.1
it is renamed Gaming Hub and already present in the drawer on the SC-56B,
so this tag causes no visible change. The in-game overlay (performance
mode switching etc.) is Game Booster, a separate feature.

### 日本語

- **画面録画** — Samsung純正の画面録画タイルをクイック設定に解放（SC-56Bで実機確認済み）
- **録画メニュー調整** — 録画オプションからワイプ（前面カメラ小窓）項目を非表示
- **スクリーンショット高度編集** — スクショ撮影後の高度な編集ツールバーを有効化
- **Game Launcher** — アプリドロワーでGame Launcherをデフォルト有効化
- **Dolbyゲームプロファイル** — ゲーム時のDolby Atmosプロファイル／デフォルトオンを有効化
- **バッテリー状態表示（BSOH）** — バッテリーの劣化状態（State of Health）設定を有効化
- **ハイエンドランチャーアニメーション** — フラッグシップ機風のOne UI Homeアニメーション
- **処理速度（パフォーマンスモード）** — 設定に「処理速度」（最適化／高速／最速）を追加。v1.7でSC-56B実機確認済み

v1.5で実機検証済みです（Game Launcherのみ、Gaming Hubとして
最初から存在するため変化なし）。

## 仕組み

起動時（post-fs-data）に `/system/etc/floating_feature.xml` をコピーし、
下記のタグを書き換えたコピーを元の場所にbind mountします。
純正ファイル自体は変更しないので、**モジュールを無効化／削除して再起動すれば
完全に元に戻ります。**

同じ `floating_feature.xml` を被せるモジュールを複数入れると、実行順で
片方の変更が消えることがあります。このモジュール1つに統合してください。

## 有効化するタグと動作確認状況

確認環境：SC-56B / Android 13 / One UI 5.1（ビルド `SC56BOMU1CXC1`）

| 機能 | タグ | 値 | 実機確認 |
|---|---|---|---|
| 画面録画 | `SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_SCREEN_RECORDER` | `TRUE` | ✅ 確認済み（起動約1分後にクイック設定へタイルが追加され、純正の録画ダイアログが動作） |
| 録画メニュー調整（ワイプ項目を非表示） | `SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_SCREEN_RECORDER_ITEM` | `-pip` | ✅ 画面録画と同時導入 |
| スクリーンショット高度編集 | `SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_SCREEN_CAPTURE_ADVANCED_EDIT_VI` | `TRUE` | ✅ 確認済み（v1.5実機検証） |
| Game Launcher | `SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_DEFAULT_GAMELAUNCHER_ENABLE` | `TRUE` | 変化なし（One UI 5.1ではGaming Hubとして最初からドロワーに存在）|
| Dolbyゲームプロファイル | `SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DEFAULT_ON_DOLBY_IN_GAME` / `SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DOLBY_GAME_PROFILE` | `TRUE` | ✅ 確認済み（v1.5実機検証） |
| バッテリー状態表示（BSOH） | `SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS` | `TRUE` | ✅ 確認済み（v1.5実機検証） |
| ハイエンドランチャーアニメーション | `SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ANIMATION_TYPE` | `HighEnd` | ✅ 確認済み（v1.5実機検証） |
| 処理速度（パフォーマンスモード） | `SEC_FLOATING_FEATURE_COMMON_SUPPORT_HIGH_PERFORMANCE_MODE` / `SEC_FLOATING_FEATURE_SYSTEM_SUPPORT_ENHANCED_CPU_RESPONSIVENESS` / `SEC_FLOATING_FEATURE_SYSTEM_SUPPORT_ENHANCED_PROCESSING` | `TRUE` | ✅ 確認済み（v1.7実機検証。タグだけでは項目が出ず、起動時にsettings値 `enhanced_processing` / `sem_enhanced_cpu_responsiveness` が未設定の場合のみ書き込むことで表示。ユーザーの選択は保持） |

v1.5を実機検証し、Game Launcher以外は動作確認できました。
Game LauncherはOne UI 5.1ではGaming Hubに改名されており、SC-56Bでは
最初からドロワーに存在するため、このタグによる見た目の変化はありません。
ゲーム中に開くオーバーレイ（パフォーマンスモード切替など）は
Game Booster側の機能で、このタグとは別物です。

なお、フラッシュ通知・超省電力モード・かんたんモードはSC-56Bでは
最初から `TRUE` だったため、このモジュールでは触っていません。
解像度切替タグは720pパネルのため入れていません。
AOD・DeX・BixbyはSC-56Bに実体パッケージがなく、タグだけでは有効化できませんでした。

## インストール

前提：Magiskでroot取得済みのSC-56B（純正One UI）。

1. Releasesから `SC56B-Flagship-Feature-v1.7.zip` をダウンロード
2. Magiskアプリ → モジュール → ストレージからインストール → zipを選択
3. 再起動
4. クイック設定パネルの編集画面で「画面録画」タイルを追加
   （タイルは起動して約1分後に現れることがあります）
5. 設定で「処理速度」を検索して、最適化／高速／最速を選ぶ
   （項目が出ない場合は、もう一度再起動してから確認してください。
   初回起動時にsettings値を書き込むため、表示まで1回余分に
   再起動が要る場合があります）

ハイエンドアニメーションを見る場合は、開発者向けオプションの
アニメーションスケールをオフ以外にしてください。Dimensity 700では
カクつく可能性があります。

## 注意

- 対象はSC-56Bです。他機種・他ファームウェアでは未検証です。
- root化・Knoxトリップ等のリスクは導入者自身の責任でお願いします。
- 問題が出たらモジュールを無効化して再起動すれば元に戻ります。

## 変更履歴

- **v1.7** — 処理速度（パフォーマンスモード）切替を追加。実機確認済み。
- **v1.6** — Magiskアプリ内アップデート対応（updateJson追加）。タグの変更なし。
- **v1.5** — GitHub公開用に作者名（Y2K5Editor）と説明文を整備。タグの変更なし。
- **v1.4** — モジュール名を「SC56B Flagship Feature」に変更。
- **v1.3** — ハイエンドランチャーアニメーション（`HighEnd`）を追加。
- **v1.2** — Game Launcher、Dolbyゲーム系2タグ、バッテリー状態表示（BSOH）を追加。
- **v1.1** — 画面録画＋録画メニュー調整＋スクショ高度編集の3タグ版。実機で画面録画タイルの出現を確認。
- **v1.0** — 画面録画タグのみの初版。
