#!/usr/bin/env bash
# Links the files in this repository into $HOME and sets up GitHub CLI aliases.
#
# Usage: ./install.sh [--dry-run]
#
# Existing files are moved to <file>.backup.<timestamp> before being replaced.
# Running it again is safe: links that are already correct are left alone.
# GitHub Codespaces runs this script automatically when this repository is
# selected as your dotfiles repository.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
TIMESTAMP="$(date +%Y%m%d%H%M%S)"
DRY_RUN=false

case "${1:-}" in
	"") ;;
	-n | --dry-run) DRY_RUN=true ;;
	-h | --help)
		sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'
		exit 0
		;;
	*)
		echo "Unknown option: $1 (try --help)" >&2
		exit 1
		;;
esac

run() {
	if $DRY_RUN; then
		echo "[dry-run] $*"
	else
		"$@"
	fi
}

# link <file in repo> <target path>
link() {
	local source="$DOTFILES_DIR/$1"
	local target="$2"

	if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
		echo "ok      $target"
		return
	fi

	if [ -e "$target" ] || [ -L "$target" ]; then
		echo "backup  $target -> $target.backup.$TIMESTAMP"
		run mv "$target" "$target.backup.$TIMESTAMP"
	fi

	echo "link    $target -> $source"
	run mkdir -p "$(dirname "$target")"
	run ln -s "$source" "$target"
}

# Create ~/.gitconfig.local for identity and machine-specific settings.
# If an existing ~/.gitconfig (not ours) already sets an identity, keep it.
setup_local_gitconfig() {
	local local_config="$HOME/.gitconfig.local"
	local name="" email=""

	if [ -e "$local_config" ]; then
		echo "ok      $local_config"
		return
	fi

	if [ -f "$HOME/.gitconfig" ] && [ ! -L "$HOME/.gitconfig" ]; then
		name="$(git config --file "$HOME/.gitconfig" user.name || true)"
		email="$(git config --file "$HOME/.gitconfig" user.email || true)"
	fi

	echo "create  $local_config"
	$DRY_RUN && return

	cat >"$local_config" <<-'EOF'
		# Machine-specific git settings, included by ~/.gitconfig.
		# This file is not part of the dotfiles repository.
	EOF
	if [ -n "$name" ] || [ -n "$email" ]; then
		[ -n "$name" ] && git config --file "$local_config" user.name "$name"
		[ -n "$email" ] && git config --file "$local_config" user.email "$email"
		echo "        copied user.name and user.email from your old ~/.gitconfig"
	else
		cat >>"$local_config" <<-'EOF'
			# [user]
			# 	name = Your Name
			# 	email = you@example.com
		EOF
		echo "        set your identity in $local_config:"
		echo "          git config --file ~/.gitconfig.local user.name \"Your Name\""
		echo "          git config --file ~/.gitconfig.local user.email you@example.com"
	fi
}

setup_local_gitconfig
link git/gitconfig "$HOME/.gitconfig"
link git/ignore "$CONFIG_HOME/git/ignore"

if $DRY_RUN; then
	echo "[dry-run] $DOTFILES_DIR/gh/aliases.sh"
else
	"$DOTFILES_DIR/gh/aliases.sh"
fi

echo "Done."
