# git-config

My git and GitHub CLI settings, aliases and global ignore rules.

## What's inside

| File | Installed to | What it does |
|---|---|---|
| `git/gitconfig` | `~/.gitconfig` | Defaults and aliases for git |
| `git/ignore` | `~/.config/git/ignore` | Files git ignores in every repository |
| `gh/aliases.sh` | (runs `gh alias set`) | Aliases for the GitHub CLI |
| `install.sh` | | Links the files above and sets up the aliases |

Your name, email and anything specific to one machine go in `~/.gitconfig.local`.
`~/.gitconfig` includes that file, and it is never committed.

## Install

```sh
git clone https://github.com/assisrafael/git-config.git ~/git-config
cd ~/git-config
./install.sh --dry-run   # preview the changes
./install.sh
```

`install.sh` links files instead of copying them, so a `git pull` in the
clone updates your settings. Files it replaces are kept as
`<file>.backup.<timestamp>`. If your old `~/.gitconfig` had `user.name` and
`user.email`, they are copied to `~/.gitconfig.local`. Otherwise set them:

```sh
git config --file ~/.gitconfig.local user.name "Your Name"
git config --file ~/.gitconfig.local user.email you@example.com
```

Running `install.sh` again is safe.

### GitHub Codespaces

In [Codespaces settings](https://github.com/settings/codespaces), turn on
**Automatically install dotfiles** and pick this repository. Codespaces then
runs `install.sh` in every new codespace.

## Notable defaults

- `pull.rebase`, `rebase.autoStash`, `rebase.autoSquash`, `rebase.updateRefs`
- `push.autoSetupRemote`: the first `git push` on a new branch sets its upstream
- `fetch.prune`: deleted remote branches go away on fetch
- `merge.conflictStyle = zdiff3`, `diff.algorithm = histogram`, `rerere.enabled`
- `branch.sort = -committerdate`: `git branch` lists recent branches first

Some settings need git 2.38 or newer.

## Git aliases

| Alias | Command |
|---|---|
| `st` | `status -sb` |
| `co`, `sw`, `br`, `ci`, `cp` | `checkout`, `switch`, `branch`, `commit`, `cherry-pick` |
| `df`, `dc` | `diff`, `diff --cached` |
| `ca`, `can` | amend the last commit (`can` keeps its message) |
| `fixup <sha>` | `commit --fixup <sha>` |
| `undo` | undo the last commit and keep its changes staged |
| `unstage <file>` | `restore --staged <file>` |
| `lg`, `lga` | compact graph log (`lga` shows all branches) |
| `last` | last commit with file stats |
| `pf` | `push --force-with-lease --force-if-includes` |
| `sync` | fetch all remotes, then pull with rebase |
| `gone` | list local branches whose remote branch was deleted |
| `prune-gone` | delete those branches (unmerged ones are kept) |
| `default-branch` | print origin's default branch |
| `aliases` | list all aliases |

## GitHub CLI aliases

| Alias | Command |
|---|---|
| `gh co <pr>` | `pr checkout` |
| `gh prc`, `gh prd` | create a PR (`prd` as draft), filled from commits |
| `gh prs`, `gh prl` | PR status, your open PRs |
| `gh prv` | open the current PR in the browser |
| `gh prm` | squash-merge the PR and delete its branch |
| `gh checks` | watch the PR's CI checks |
| `gh reviews` | PRs waiting for your review |
| `gh ic`, `gh il` | create an issue, list issues assigned to you |
| `gh rv` | open the repository in the browser |

Never commit `~/.config/gh/hosts.yml`: it holds your GitHub tokens.

## License

[MIT](LICENSE)
