# Luaスクリプトのフォーマット

`src/core/scripts/`および`src/avatars/*/scripts/`配下のLuaスクリプトはStyLua 2.6.0でフォーマットします。推奨VS Code拡張機能を使うと、ファイル保存時に自動で整形されます。

## コミット前の整形

`pre-commit`をインストール（例: `uv tool install pre-commit`）し、リポジトリで次のコマンドを実行してフックを有効にしてください。

```sh
pre-commit install
```

対象スクリプト全体を整形する場合は、次のコマンドを実行します。

```sh
pre-commit run stylua-github --all-files
```

フックによってステージ済みファイルが変更された場合はコミットが中断されるため、整形後のファイルを再度ステージしてコミットしてください。Gitには`git add`時に動作するフックがないため、ステージ前の自動整形は保存時の設定で行います。
