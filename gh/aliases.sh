#!/usr/bin/env bash
# GitHub CLI aliases. Run this script (install.sh does it for you) to create
# or update them. Safe to run again: --clobber replaces existing aliases.
#
# gh keeps aliases in ~/.config/gh/config.yml next to other settings it edits
# itself, so they are set through `gh alias set` instead of linking that file.
# Never commit ~/.config/gh/hosts.yml: it holds your auth tokens.
set -euo pipefail

if ! command -v gh >/dev/null 2>&1; then
	echo "gh is not installed; skipping GitHub CLI aliases." >&2
	exit 0
fi

alias_set() {
	gh alias set --clobber "$@" >/dev/null
	echo "gh alias: $1"
}

# Pull requests
alias_set co 'pr checkout'
alias_set prc 'pr create --fill'
alias_set prd 'pr create --fill --draft'
alias_set prs 'pr status'
alias_set prl 'pr list --author @me'
alias_set prv 'pr view --web'
alias_set prm 'pr merge --squash --delete-branch'
alias_set checks 'pr checks --watch'
alias_set reviews 'pr list --search "review-requested:@me"'

# Issues
alias_set ic 'issue create'
alias_set il 'issue list --assignee @me'

# Repository
alias_set rv 'repo view --web'
alias_set clone 'repo clone'
