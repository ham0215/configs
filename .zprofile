# ====================
# Homebrew
# ====================
eval "$(/opt/homebrew/bin/brew shellenv)"

# ====================
# PATH（存在するディレクトリだけ追加。typeset -U で重複除去）
# ====================
typeset -U path PATH
path=(
  $HOMEBREW_PREFIX/opt/openjdk/bin(N/)
  $HOMEBREW_PREFIX/opt/curl/bin(N/)
  $HOMEBREW_PREFIX/opt/mysql-client/bin(N/)
  /usr/local/sessionmanagerplugin/bin(N/)
  $path
  $HOME/.local/bin(N/)
  $HOME/development/flutter/bin(N/)
  $HOME/.pub-cache/bin(N/)
)

# Java（brew の openjdk）
[[ -d $HOMEBREW_PREFIX/opt/openjdk ]] && export JAVA_HOME=$HOMEBREW_PREFIX/opt/openjdk
