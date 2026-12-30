> ⚠️ 動作確認まだできてない

# ディスプレイ入れ替え（Hammerspoon）

内蔵ディスプレイとサブディスプレイ（JetKVM側など）のウィンドウを、
Ctrl+Option+Cmd+T で一括入れ替えします。相対位置と相対サイズは保たれます。

## インストール

1. Hammerspoonを入れる: https://www.hammerspoon.org/
   （Homebrewなら `brew install --cask hammerspoon`）
2. `init.lua` を `~/.hammerspoon/init.lua` に置く
   （既存のinit.luaがある場合は末尾に追記）
3. Hammerspoonを起動し、アクセシビリティ権限を許可する
4. メニューバーのHammerspoonアイコン → Reload Config

## 使い方

- Ctrl+Option+Cmd+T: 全ウィンドウを反対側のディスプレイへ移動
- フルスクリーンウィンドウは対象外です
- 3画面以上の場合は、メインと最初に見つかったサブの間で入れ替えます

## メインディスプレイ自体を切り替えたい場合

displayplacer（無料）で配置を保存してトグルできます。

```sh
brew install displayplacer
displayplacer list
```

出力末尾のコマンドが現在の配置です。内蔵メイン／サブメインの2状態で
それぞれコマンドを保存し、ショートカットアプリやHammerspoonから
交互に実行すればトグルになります。

## ライセンス

MIT
