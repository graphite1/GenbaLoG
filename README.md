# GENBA LOG MVP

Swift + SwiftUI で作る、iPhone専用の現場向け音声メモアプリのMVP実装です。

## 提案プロジェクト構成

```text
GenbaLog/
  GenbaLogApp.swift
  App/
    AppCoordinator.swift
    AppDelegate.swift
  Models/
    AudioMemo.swift
    MemoStatus.swift
    MemoTag.swift
  Stores/
    AudioMemoStore.swift
  Services/
    SharedLaunchAction.swift
    SpeechRecognizerService.swift
  ViewModels/
    RecorderViewModel.swift
  Views/
    RootTabView.swift
    HomeView.swift
    RecorderView.swift
    MemoListView.swift
    MemoDetailView.swift
    Components/
      StatusBadge.swift
  Intents/
    StartRecordingIntent.swift
```

## 役割

- `Models`: メモ、タグ、ステータスの定義
- `Stores`: ローカル保存と一覧取得
- `Services`: 音声認識、App Intentからの起動フラグ共有
- `ViewModels`: 録音画面の状態管理
- `Views`: 画面UI
- `Intents`: ショートカット / アクションボタン連携

## Xcodeで必要な設定

1. Xcodeで `iOS App` プロジェクトを新規作成
2. Product Name を `GenbaLog` にする
3. Interface は `SwiftUI`、Language は `Swift`
4. Deployment Target は iOS 17 以上推奨
5. このフォルダ内の `GenbaLog` 配下ファイルをプロジェクトに追加

## Capabilities / Permissions

### 1. `Info.plist` に追加

- `Privacy - Microphone Usage Description`
  - 例: `現場メモを音声で記録するためにマイクを使用します。`
- `Privacy - Speech Recognition Usage Description`
  - 例: `音声を文字に変換してメモ保存するために使用します。`

### 2. `Signing & Capabilities`

- `App Groups` を追加
- 例: `group.com.example.genbalog`
- `GenbaLog/Services/SharedLaunchAction.swift` の `appGroupID` を同じ値に変更

この設定で、App Intents から「録音開始」のフラグをアプリへ渡せます。

## アクションボタン設定手順

1. iPhoneの `ショートカット` アプリを開く
2. `録音開始` という名前の `GENBA LOG` ショートカットを確認
3. iPhoneの `設定 > アクションボタン` を開く
4. `ショートカット` を選択
5. `GENBA LOG の録音開始` を割り当てる

## ビルド / 実行手順

1. 実機の iPhone を接続
2. Signing を設定
3. `App Groups` と `Info.plist` の権限文言を設定
4. 実行
5. 初回起動時にマイクと音声認識の許可を与える
6. ホーム画面のマイクボタン、またはショートカットから録音開始を確認

## MVPでできること

- ホーム画面に今日の件数 / 未対応件数を表示
- 音声認識の開始 / 停止
- リアルタイム文字起こし
- 保存前のテキスト編集
- タグ選択
- ローカル保存
- 一覧表示
- 詳細編集
- ステータス変更
- App Intent経由で起動後すぐ録音開始

## 補足

- 保存先は `UserDefaults` です
- 写真機能は未実装です
- 将来 `Core Data` や `SwiftData` に差し替えやすい分離にしてあります
