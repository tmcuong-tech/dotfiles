# Git Configuration

This directory contains a global Git configuration with SSH commit signing,
`delta`-powered diffs, `nvim` as the editor and merge tool, and shortcuts for
common Git commands.

## Requirements

- Git
- [Delta](https://github.com/dandavison/delta), used as the pager and for
  interactive diffs
- `nvim`, used as the editor and merge tool
- An SSH key for commit and tag signing

On Arch Linux, install Delta with:

```sh
sudo pacman -S git-delta
```

The config also refers to `~/.gitignore_global` and `~/.gitattributes_global`.
Create those files or remove the corresponding `core.excludesfile` and
`core.attributesfile` settings if you do not use them.

## Installation

From the repository root, link the config into Git's default global config
location:

```sh
ln -s "$PWD/.config/gitconfig/.gitconfig" ~/.gitconfig
```

Before using it, edit `.gitconfig` and replace `yourName` and `yourEmail` in
the `[user]` section. Set `signingkey` to the public SSH key you want Git to use
for signing. The current path expects `~/.ssh/id_ed25519.pub`.

The conditional include loads `~/.gitconfig_work` for repositories under
`~/work/`. Create that file if you want separate work identity settings, or
remove the `[includeIf "gitdir:~/work/"]` section if it is not needed.

Check the active config and signing setup with:

```sh
git config --global --list --show-origin
git var GIT_COMMITTER_IDENT
```

## Highlights

- Signs commits and tags with an SSH key.
- Rebases on pull, prunes stale branches and tags on fetch, and automatically
  sets up tracking for newly pushed branches.
- Uses `delta` for side-by-side diffs with line numbers and navigation.
- Uses `nvimdiff` for merge conflicts, with the local, base, remote, and merged
  versions shown in the configured layout.
- Includes short aliases for status, logs, staging, commits, branches, pushing,
  diffs, and stashes. Run `git aliases` to list them.

The `git hard` alias runs `git reset --hard HEAD` and discards uncommitted
changes. Use it only when that is intended.
