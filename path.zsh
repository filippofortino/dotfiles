# Keep the first occurrence of each directory, including inherited PATH entries.
typeset -U path PATH

add_to_path() {
  [[ -d "$1" && ":$PATH:" != *":$1:"* ]] || return 0
  if [[ ${2-} == append ]]; then
    path+=("$1")
  else
    path=("$1" "${path[@]}")
  fi
}

add_to_path "$DOTFILES/bin"
add_to_path "$HOME/.composer/vendor/bin"
add_to_path "$HOME/.node/bin"
add_to_path "$HOME/.hubspot/bin"

# Preserve existing commands such as kubectl ahead of Docker's bundled tools.
add_to_path "$HOME/.config/composer/vendor/bin" append
add_to_path "$HOME/.docker/bin" append

# Use project specific binaries before global ones
add_to_path "vendor/bin"
add_to_path "node_modules/.bin"
