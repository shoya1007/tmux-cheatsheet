# tmux-cheatsheet

tmux のキーバインドをカテゴリ別に表示するチートシートプラグイン。

`prefix + ?` でポップアップ表示され、セッション・ウィンドウ・ペイン・コピーモード（vi）のキーバインドを日英併記で一覧できます。ユーザー定義のカスタムバインドも自動検出して表示します。

## インストール

### TPM (Tmux Plugin Manager)

`~/.tmux.conf` に以下を追加:

```bash
set -g @plugin 'shoya1007/tmux-cheatsheet'
```

その後 `prefix + I` でインストール。

### 手動インストール

```bash
git clone https://github.com/shoya1007/tmux-cheatsheet.git ~/path/to/tmux-cheatsheet
```

`~/.tmux.conf` に以下を追加:

```bash
run-shell ~/path/to/tmux-cheatsheet/cheatsheet.tmux
```

tmux を再読み込み:

```bash
tmux source-file ~/.tmux.conf
```

## 使い方

`prefix + ?` を押すとチートシートがポップアップで表示されます。`q` または `Esc` で閉じます。

### 表示内容

- **SESSION** - セッション操作（デタッチ、一覧、名前変更など）
- **WINDOW** - ウィンドウ操作（作成、切替、レイアウトなど）
- **PANE** - ペイン操作（分割、移動、リサイズなど）
- **COPY / BUFFER** - コピー＆ペースト
- **COPY MODE (vi)** - vi モードでの移動・検索・選択・コピー操作
- **MISC** - その他（コマンドプロンプト、時計など）
- **CUSTOM** - ユーザー定義のカスタムバインド（自動検出）

## 要件

- tmux 3.2 以降（`display-popup` を使用）
- bash 3.2 以降（macOS デフォルトで動作）
