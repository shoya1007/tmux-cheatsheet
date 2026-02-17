#!/usr/bin/env bash
# tmux-cheatsheet: Display categorized keybinding cheatsheet in a popup
# Compatible with bash 3.2+ (macOS default)

BOLD='\033[1m'
DIM='\033[2m'
CYAN='\033[36m'
GREEN='\033[32m'
YELLOW='\033[33m'
MAGENTA='\033[35m'
BLUE='\033[34m'
RESET='\033[0m'

PREFIX=$(tmux show-option -gv prefix 2>/dev/null || echo "C-b")

# Detect custom bindings (user-defined, not in our known list)
get_custom_bindings() {
  tmux list-keys -T prefix 2>/dev/null | while IFS= read -r line; do
    # Extract key: handle both "bind-key -T prefix KEY" and "bind-key -r -T prefix KEY"
    local key=$(echo "$line" | sed -E 's/^bind-key[[:space:]]+(-r[[:space:]]+)?-T[[:space:]]+prefix[[:space:]]+([^[:space:]]+).*/\2/')
    # Extract command after the key
    local cmd=$(echo "$line" | sed -E 's/^bind-key[[:space:]]+(-r[[:space:]]+)?-T[[:space:]]+prefix[[:space:]]+[^[:space:]]+[[:space:]]+(.*)/\2/')

    # Normalize escaped keys: \", \#, \$, \%, \', \{, \}, \~, \;
    local nkey=$(echo "$key" | sed 's/^\\//');

    # Skip all known default keys
    case "$nkey" in
      Space|'"'|'%'|'!'|'$'|'#'|"'"|'('|')'|','|'-'|'.'|'/'|':'|';'|'<'|'='|'>'|'?') continue ;;
      C|D|E|L|M|'['|']'|'&'|'{'|'}'|'~') continue ;;
      [0-9]|c|n|p|l|w|d|s|x|z|q|o|m|i|r|t|f) continue ;;
      Up|Down|Left|Right|PPage|DC) continue ;;
      C-Up|C-Down|C-Left|C-Right) continue ;;
      M-Up|M-Down|M-Left|M-Right) continue ;;
      S-Up|S-Down|S-Left|S-Right) continue ;;
      M-[0-9]|M-n|M-o|M-p) continue ;;
      C-z|C-o|C-b) continue ;;
    esac

    # Shorten command for display
    local desc="$cmd"
    case "$cmd" in
      *split-window*-h*) desc="縦分割 (split vertical)" ;;
      *split-window*)    desc="横分割 (split horizontal)" ;;
      *new-window*)      desc="新規ウィンドウ (new window)" ;;
      *select-pane*)     desc="ペイン選択 (select pane)" ;;
      *resize-pane*)     desc="リサイズ (resize pane)" ;;
      *run-shell*)       desc="シェル実行 (run shell)" ;;
      *display-popup*)   desc="ポップアップ (popup)" ;;
      *copy-mode*)       desc="コピーモード (copy mode)" ;;
    esac
    # Truncate long descriptions
    if [ ${#desc} -gt 45 ]; then
      desc="${desc:0:42}..."
    fi
    printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "$nkey" "$desc"
  done
}

# ── Output ────────────────────────────────────────

printf "\n"
printf " ${BOLD}${CYAN}tmux Cheatsheet${RESET}  ${DIM}(prefix = ${PREFIX})${RESET}\n"
printf " ${DIM}──────────────────────────────────────────────────────────${RESET}\n"

# ── Session ──
printf "\n ${BOLD}${MAGENTA} SESSION${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "d"   "デタッチ (detach)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "s"   "セッション一覧 (choose session)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" '$'   "セッション名変更 (rename session)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "("   "前のセッション (prev session)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" ")"   "次のセッション (next session)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "L"   "最後のセッション (last session)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "D"   "クライアント選択 (choose client)"

# ── Window ──
printf "\n ${BOLD}${GREEN} WINDOW${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "c"     "新規ウィンドウ (new window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "n"     "次のウィンドウ (next window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "p"     "前のウィンドウ (prev window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "l"     "最後のウィンドウ (last window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "w"     "ウィンドウ一覧 (choose window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" ","     "ウィンドウ名変更 (rename window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "&"     "ウィンドウ削除 (kill window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "0-9"   "ウィンドウ0-9へ (select window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "'"     "番号でウィンドウ選択 (by index)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "."     "ウィンドウ移動 (move window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "f"     "ウィンドウ検索 (find window)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "!"     "ペインをウィンドウに (break pane)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "Space" "レイアウト切替 (next layout)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "E"     "均等レイアウト (even layout)"

# ── Pane ──
printf "\n ${BOLD}${CYAN} PANE${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" '"'     "横分割 (split horizontal)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "%%"    "縦分割 (split vertical)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "o"     "次のペイン (next pane)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" ";"     "最後のペイン (last pane)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "q"     "ペイン番号表示 (display numbers)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "x"     "ペイン削除 (kill pane)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "z"     "ペイン最大化 (zoom toggle)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "{"     "ペインを前に移動 (swap up)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "}"     "ペインを後に移動 (swap down)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "m"     "ペインをマーク (mark pane)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "M"     "マーク解除 (clear mark)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "Arrow"  "矢印キーでペイン移動 (select pane)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-Arrow" "ペインリサイズ (resize)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "M-Arrow" "ペインリサイズ×5 (resize x5)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "M-1..5"  "レイアウト切替 (select layout)"

# ── Copy / Buffer ──
printf "\n ${BOLD}${YELLOW} COPY / BUFFER${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "["   "コピーモード (copy mode)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "]"   "ペースト (paste buffer)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "#"   "バッファ一覧 (list buffers)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "="   "バッファ選択 (choose buffer)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "-"   "バッファ削除 (delete buffer)"

# ── Copy Mode (vi) ──
WHITE='\033[37m'
printf "\n ${BOLD}${YELLOW} COPY MODE (vi)${RESET}  ${DIM}prefix + [ で開始${RESET}\n"

printf "\n  ${DIM}-- 移動 --${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "h j k l"  "左 下 上 右 (cursor move)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "w"        "次の単語 (next word)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "b"        "前の単語 (prev word)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "e"        "単語の末尾 (word end)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "W / B / E" "空白区切り版 (WORD move)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "0"        "行頭 (start of line)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "^"        "最初の非空白 (first non-blank)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" '$'        "行末 (end of line)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "g"        "先頭行 (top of history)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "G"        "末尾行 (bottom of history)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "H / M / L" "画面 上/中/下 (top/mid/bottom)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "{ / }"    "前/次の段落 (paragraph)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "%%"       "対応する括弧 (matching bracket)"

printf "\n  ${DIM}-- スクロール --${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-u"      "半ページ上 (half page up)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-d"      "半ページ下 (half page down)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-b"      "1ページ上 (page up)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-f"      "1ページ下 (page down)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-y / C-e" "1行スクロール 上/下 (scroll)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "J / K"    "スクロール 下/上 (scroll)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "z"        "カーソル行を中央に (scroll middle)"

printf "\n  ${DIM}-- 検索 --${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "/"        "下方向検索 (search forward)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "?"        "上方向検索 (search backward)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "n"        "次の一致 (next match)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "N"        "前の一致 (prev match)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "*"        "カーソル語を前方検索 (search word fwd)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "#"        "カーソル語を後方検索 (search word bwd)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "f / F"    "行内前方/後方ジャンプ (jump to char)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "t / T"    "文字の手前へジャンプ (jump before char)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "; / ,"    "ジャンプ繰返し/逆 (repeat/reverse jump)"

printf "\n  ${DIM}-- 選択 & コピー --${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "v"        "選択開始 (begin selection)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "V"        "行選択 (select line)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-v"      "矩形選択 (rectangle toggle)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "o"        "選択の反対端へ (other end)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "y"        "コピー (yank/copy)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "Enter"    "コピー (copy & cancel)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "D"        "行末までコピー (copy to end of line)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "A"        "選択追加してコピー (append & copy)"

printf "\n  ${DIM}-- その他 --${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "q / Esc"  "コピーモード終了 (cancel)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" ":"        "行番号へ移動 (goto line)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "X"        "マーク設定 (set mark)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "M-x"      "マークへジャンプ (jump to mark)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "P"        "位置情報表示 (toggle position)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "r"        "ペインから更新 (refresh from pane)"

# ── Misc ──
printf "\n ${BOLD}${BLUE} MISC${RESET}\n"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" ":"   "コマンドプロンプト (command prompt)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "?"   "このチートシート (this cheatsheet)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "/"   "キー説明表示 (describe key)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "t"   "時計表示 (clock)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "i"   "ウィンドウ情報 (display info)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "r"   "画面リフレッシュ (refresh)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C"   "カスタマイズ (customize)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "~"   "メッセージ履歴 (show messages)"
printf "  ${BOLD}%-12s${RESET} ${DIM}%s${RESET}\n" "C-z" "サスペンド (suspend)"

# ── Custom (user-defined) bindings ──
CUSTOM=$(get_custom_bindings)
if [ -n "$CUSTOM" ]; then
  printf "\n ${BOLD}${RED} CUSTOM${RESET}\n"
  echo "$CUSTOM"
fi

printf "\n ${DIM}q/Esc: 閉じる  |  prefix + ? でこの画面を表示${RESET}\n\n"
