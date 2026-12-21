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

Features other than the screen recorder are enabled by tag but not yet
verified on real hardware; if the app itself is missing from the
firmware, the flag alone will not make it appear.

### 日本語

- **画面録画** — Samsung純正の画面録画タイルをクイック設定に解放（SC-56Bで実機確認済み）
- **録画メニュー調整** — 録画オプションからワイプ（前面カメラ小窓）項目を非表示
- **スクリーンショット高度編集** — スクショ撮影後の高度な編集ツールバーを有効化
- **Game Launcher** — アプリドロワーでGame Launcherをデフォルト有効化
- **Dolbyゲームプロファイル** — ゲーム時のDolby Atmosプロファイル／デフォルトオンを有効化
- **バッテリー状態表示（BSOH）** — バッテリーの劣化状態（State of Health）設定を有効化
- **ハイエンドランチャーアニメーション** — フラッグシップ機風のOne UI Homeアニメーション

画面録画以外はタグ設定済みですが実機未確認です。アプリ自体が
ファームウェアに入っていない機能は、フラグだけでは現れません。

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
| スクリーンショット高度編集 | `SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_SCREEN_CAPTURE_ADVANCED_EDIT_VI` | `TRUE` | 未確認 |
| Game Launcher | `SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_DEFAULT_GAMELAUNCHER_ENABLE` | `TRUE` | 未確認（v1.2で追加） |
| Dolbyゲームプロファイル | `SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DEFAULT_ON_DOLBY_IN_GAME` / `SEC_FLOATING_FEATURE_AUDIO_SUPPORT_DOLBY_GAME_PROFILE` | `TRUE` | 未確認（v1.2で追加） |
| バッテリー状態表示（BSOH） | `SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS` | `TRUE` | 未確認（v1.2で追加） |
| ハイエンドランチャーアニメーション | `SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ANIMATION_TYPE` | `HighEnd` | 未確認（v1.3で追加） |

「未確認」は、タグは設定されるものの、この端末で実際に画面へ現れるか
まだ確かめていないものです。アプリ自体がファームウェアに入っていない
機能は、フラグだけでは出てきません。

なお、フラッシュ通知・超省電力モード・かんたんモードはSC-56Bでは
最初から `TRUE` だったため、このモジュールでは触っていません。
高パフォーマンスモードは解像度切替とセットの情報が多く、720pの
この端末には入れていません。

## インストール

前提：Magiskでroot取得済みのSC-56B（純正One UI）。

1. Releasesから `SC56B-Flagship-Feature-v1.5.zip` をダウンロード
2. Magiskアプリ → モジュール → ストレージからインストール → zipを選択
3. 再起動
4. クイック設定パネルの編集画面で「画面録画」タイルを追加
   （タイルは起動して約1分後に現れることがあります）

ハイエンドアニメーションを見る場合は、開発者向けオプションの
アニメーションスケールをオフ以外にしてください。Dimensity 700では
カクつく可能性があります。

## 注意

- 対象はSC-56Bです。他機種・他ファームウェアでは未検証です。
- root化・Knoxトリップ等のリスクは導入者自身の責任でお願いします。
- 問題が出たらモジュールを無効化して再起動すれば元に戻ります。

## 変更履歴

- **v1.5** — GitHub公開用に作者名（Y2K5Editor）と説明文を整備。タグの変更なし。
- **v1.4** — モジュール名を「SC56B Flagship Feature」に変更。
- **v1.3** — ハイエンドランチャーアニメーション（`HighEnd`）を追加。
- **v1.2** — Game Launcher、Dolbyゲーム系2タグ、バッテリー状態表示（BSOH）を追加。
- **v1.1** — 画面録画＋録画メニュー調整＋スクショ高度編集の3タグ版。実機で画面録画タイルの出現を確認。
- **v1.0** — 画面録画タグのみの初版。
