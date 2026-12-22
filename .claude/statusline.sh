#!/bin/bash

input=$(cat)

# jqを使用して値を抽出
VERSION=$(echo "$input" | jq -r '.version')
MODEL_DISPLAY=$(echo "$input" | jq -r '.model.display_name')
CURRENT_DIR=$(echo "$input" | jq -r '.workspace.current_dir')
DIR_BASENAME="${CURRENT_DIR##*/}"

# コンテキスト使用率を取得
PCT=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
[[ "$PCT" =~ ^[0-9]+$ ]] || PCT=0

# ANSI カラー
DIM='\033[2m'
WHITE='\033[90m'
CYAN='\033[36m'
BLUE='\033[34m'
GREEN='\033[32m'
YELLOW='\033[33m'
RED='\033[31m'
RESET='\033[0m'

# gitリポジトリ内の場合はブランチ名を表示
GIT_INFO=""
if [ -d "$CURRENT_DIR" ]; then
    BRANCH=$(cd "$CURRENT_DIR" && git branch --show-current 2>/dev/null)
    if [ -n "$BRANCH" ]; then
        GIT_INFO=" ${GREEN}🌿 ${BRANCH}${RESET}"
    fi
fi

# コンテキスト使用率のカラーゲージ（10分割・四捨五入）
SEGMENTS=10
FILLED=$(( (PCT * SEGMENTS + 50) / 100 ))
[ "$FILLED" -gt "$SEGMENTS" ] && FILLED=$SEGMENTS
[ "$FILLED" -lt 0 ] && FILLED=0
EMPTY=$(( SEGMENTS - FILLED ))

BAR=""
for ((i=0; i<FILLED; i++)); do BAR="${BAR}█"; done
for ((i=0; i<EMPTY; i++)); do BAR="${BAR}░"; done

# 使用率で色分け（緑→黄→赤）
if [ "$PCT" -ge 80 ]; then
    CTX_COLOR="$RED"
elif [ "$PCT" -ge 50 ]; then
    CTX_COLOR="$YELLOW"
else
    CTX_COLOR="$GREEN"
fi

SEP="${DIM}│${RESET}"

printf "${WHITE}v%s${RESET} ${CYAN}🤖 %s${RESET} ${SEP} ${BLUE}📁 %s${RESET}%b ${SEP} 🧠 ${CTX_COLOR}⟦%s⟧ %s%%${RESET}\n" \
  "$VERSION" "$MODEL_DISPLAY" "$DIR_BASENAME" "$GIT_INFO" "$BAR" "$PCT"
