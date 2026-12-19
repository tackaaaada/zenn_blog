# zenn_blog
Zenn blog用です。

## 開発環境 (Nix)

Flakes を有効にした Nix が必要です。

```sh
nix develop                     # bun / node / git が入ったシェルを起動
bun install --frozen-lockfile   # bun.lock どおりに依存を取得
bunx zenn preview               # http://localhost:8000
```

ツールのバージョンは `flake.lock` で固定されます。更新するときは `nix flake update` を実行してください。

Nix の管理外のもの:

- 図の SVG が指定する macOS のフォント (Hiragino Sans, SF Mono, Menlo)
- `bun.lock` の取得元レジストリ `https://npm.flatt.tech/` (認証トークンを使う場合は各自の `~/.npmrc`)
- GitHub の SSH 鍵と、Zenn 側のリポジトリ連携設定
