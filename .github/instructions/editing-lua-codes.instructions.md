---
description: Instructions for creating and editing Lua code under src/.
applyTo: 'src/**/*.lua'
---

# Editing Lua code

## 作業規約

- コードの作成・編集後は、StyLuaを使って対象のLuaファイルをフォーマットする。
  `stylua`コマンドが利用できない場合は、先にプロジェクトで使用するStyLua 2.6.0をセットアップし、コマンドが利用可能であることを確認してからフォーマットする。
  フォーマットには`stylua <対象ファイル>`を実行するか、VS Codeの保存時フォーマットを使用する。
