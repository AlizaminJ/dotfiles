export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

_nvm_script=${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/opt/nvm/nvm.sh}
[[ -r "$_nvm_script" ]] || _nvm_script=$NVM_DIR/nvm.sh
[[ -r "$_nvm_script" ]] || { unset _nvm_script; return 0; }

_nvm_load() {
  [[ -n ${_nvm_loaded:-} ]] && return 0
  _nvm_loaded=1
  unfunction nvm 2>/dev/null
  mkdir -p "$NVM_DIR"
  source "$_nvm_script"
}

# Load nvm only on first use to keep shell startup fast.
nvm() {
  _nvm_load
  nvm "$@"
}

# Switch node automatically when entering a directory with an .nvmrc.
_nvm_auto_use() {
  [[ -f .nvmrc ]] || return 0
  _nvm_load
  nvm use --silent 2>/dev/null || print -u2 "nvm: version in .nvmrc not installed; run: nvm install"
}
autoload -U add-zsh-hook
add-zsh-hook chpwd _nvm_auto_use
_nvm_auto_use
