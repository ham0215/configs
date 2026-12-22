# brew shellenv を通らないシェル向けの保険
: ${HOMEBREW_PREFIX:=/opt/homebrew}

# ====================
# 履歴
# ====================
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt share_history        # tmux全ウィンドウで履歴共有
setopt hist_ignore_all_dups # 重複除去
setopt hist_ignore_space    # スペース始まりは記録しない
setopt hist_reduce_blanks   # 余分な空白を除去

# ====================
# プロンプト: ディレクトリ + git ブランチ
# ====================
autoload -Uz colors && colors
autoload -Uz vcs_info add-zsh-hook
add-zsh-hook precmd vcs_info
zstyle ':vcs_info:git:*' formats ' %F{yellow}(%b)%f'
setopt prompt_subst
PROMPT='%F{cyan}%c%f${vcs_info_msg_0_} %% '

# ====================
# 補完
# ====================
fpath=($HOMEBREW_PREFIX/share/zsh/site-functions(N/) $fpath)
autoload -Uz compinit && compinit -u
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'  # 大文字小文字無視
zstyle ':completion:*' menu select                           # 矢印キー選択

# ====================
# 一般設定
# ====================
stty stop undef
setopt nonomatch

# ====================
# キーバインド (peco / fzf)
# ====================
# Ctrl+R: 履歴検索 (peco)
function peco-history-selection() {
  BUFFER=$(history -n 1 | tail -r | awk '!a[$0]++' | peco)
  CURSOR=$#BUFFER
  zle reset-prompt
}
zle -N peco-history-selection
bindkey '^R' peco-history-selection

# Ctrl+G: リポジトリ移動 (fzf)
function fzf-repo() {
  local repo=$(find ~/dev/repos -mindepth 2 -maxdepth 2 -type d 2>/dev/null | fzf --height 40% --reverse)
  if [[ -n $repo ]]; then
    cd "$repo"
    zle reset-prompt
  fi
}
zle -N fzf-repo
bindkey '^G' fzf-repo

# Ctrl+W: worktree 移動 (fzf)
function fzf-worktree() {
  local wt=$(find ~/dev/worktrees -mindepth 1 -maxdepth 1 -type d 2>/dev/null | fzf --height 40% --reverse)
  if [[ -n $wt ]]; then
    cd "$wt"
    zle reset-prompt
  fi
}
zle -N fzf-worktree
bindkey '^W' fzf-worktree

# ====================
# git ヘルパー
# ====================
# ブランチ切り替え (peco)
function gc() {
  local c=$(git branch | peco | sed -e 's/^[* ]*//' | awk '{print $1}')
  [[ -n $c ]] && git switch "$c"
}

# 現在のブランチを push
function gp() {
  git push origin HEAD
}

# ====================
# プラグイン（入っていれば読み込む）
# ====================
for f in \
  $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
  $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
do
  [[ -f $f ]] && source $f
done
unset f

# ====================
# エイリアス
# ====================
alias vi="nvim"
alias vim="nvim"

# 1文字
alias a="op run --env-file=.env.op -- docker compose up --build -d"
alias b="git switch -c"
alias c="~/ham-ws/scripts/claude-run.sh"
alias d="git diff"
alias f="find . -name"
alias g="git grep"
alias h="gc"
alias i="git branch -D"
alias j="git status"
alias k="git pull"
alias l="ls -ltr"
alias m="git commit"
alias n="git add"
alias o="open ."
alias p="gp"
alias q="docker compose logs -f"
alias s="docker compose restart"
alias t="tail -f"
alias u="git branch"
alias v="~/ham-ws/scripts/start-workstation.sh"
alias w="docker container ls"
alias x="docker compose exec"
alias y="open https://ham0215.github.io/alias.html"
alias z="docker compose down"

# ====================
# ツール初期化
# ====================
[[ -x $HOME/.local/bin/mise ]] && eval "$($HOME/.local/bin/mise activate zsh --shims)"

# ====================
# このマシンだけの設定・秘密情報（リポジトリには入れない）
# ====================
[[ -f $HOME/.zshrc.local ]] && source $HOME/.zshrc.local
