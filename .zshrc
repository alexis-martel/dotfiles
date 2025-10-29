# Place in ~/.zshrc
# Requires Alacritty window.dynamic_title: true

_set_alacritty_title() {
  printf '\033]0;%s\a' "$1"
}

# preexec: called just before a command is executed (can show running command)
preexec() {
  # $1 contains the command line about to be executed
  _set_alacritty_title "${PWD/#$HOME/~} — ${1%% *} — ${COLUMNS}×${LINES}"
}

# precmd: called before each prompt (show size + cwd)
precmd() {
  # zsh updates COLUMNS and LINES automatically
  _set_alacritty_title "${PWD/#$HOME/~} — zsh — ${COLUMNS}×${LINES}"
}

# Optional: update title on window resize (SIGWINCH) while at prompt
TRAPWINCH() {
  precmd
}
