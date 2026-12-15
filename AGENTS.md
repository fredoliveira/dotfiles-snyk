# AGENTS.md

Dotfiles for one machine: Fred's Snyk work laptop (macOS, Apple Silicon),
managed with [chezmoi](https://www.chezmoi.io). It is a trimmed-down copy of
the personal setup at https://github.com/fredoliveira/dotfiles. The two repos
are independent: there is no shared history and nothing syncs automatically.

## Ground rules

- **This repo is public.** Never commit secrets, tokens, private keys, internal
  Snyk hostnames, or anything else that is internal to Snyk.
- **One machine, no conditionals.** Don't add per-machine prompts, flags or
  `{{ if }}` branches. The only prompt is `reset_dock`. If something doesn't
  belong on the work laptop, leave it out instead of gating it.
- **Work only.** No personal apps, personal sync folders or personal services.
- **Keep it small.** Don't add tools or config "just in case".
- A fix that isn't work-specific (zsh, git, ripgrep, editor config) probably
  applies to the personal repo too. Say so; don't try to change that repo
  from here.

## Layout

`.chezmoiroot` points at `home/`, so only `home/` is applied to `$HOME`.
`README.md` and this file are never installed.

- `home/.chezmoi.toml.tmpl`: the data (`name`, `email`, `reset_dock`).
- `home/.chezmoiscripts/`: bootstrap scripts.
  - `run_onchange_before_install-packages.sh`: Homebrew, CLI packages, casks,
    fonts, antidote, Claude Code. Runs *before* files are applied, so a
    failure here blocks everything. Keep it idempotent.
  - `run_onchange_after_install-mise-packages.sh.tmpl`: `mise install`, rerun
    when `dot_config/mise/config.toml` changes.
  - `run_once_after_macos_setup.sh`: macOS `defaults`.
  - `run_once_after_configure-dock.sh.tmpl`: clears the Dock when
    `reset_dock` is true.
- `home/dot_*`, `home/dot_config/*`: the dotfiles, using chezmoi's naming
  (`dot_` becomes `.`, `private_` means mode 0600, `.tmpl` is a Go template).
  Only use `.tmpl` when the file really needs template data.

## Things that are deliberate

- Casks install with `--adopt` so apps IT already installed don't abort the
  bootstrap.
- There is no `~/.ssh/authorized_keys`.
- Commits are signed through 1Password (`op-ssh-sign`) with the
  "Snyk laptop 2026-12" key in the Employee vault. The same key is the GitHub
  SSH login key. Don't put the personal key back.
- The hostname is managed by IT and is never set here.
- `.zshrc` turns `extended_glob` off. Don't use `(#q...)` glob qualifiers or
  other extended-glob syntax in it.

## Checking a change

Never run `chezmoi apply` from this checkout against the real home directory.
Render into a throwaway directory instead:

```sh
T=$(mktemp -d)
cz() { chezmoi --source "$PWD" --destination "$T/dest" --config "$T/chezmoi.toml" \
  --persistent-state "$T/state.boltdb" --cache "$T/cache" "$@"; }
mkdir "$T/dest"
cz init --promptBool "reset the dock=false"
cz apply --exclude scripts   # writes the dotfiles into $T/dest, runs nothing
cz managed --include all     # what would be managed
```

Then check the result:

```sh
zsh -n "$T/dest/.zshrc"
sh -n home/.chezmoiscripts/*.sh
```

The install scripts change the machine (Homebrew installs, macOS `defaults`).
Don't execute them to test; syntax-check and read them.

## Commits

Conventional commits (`feat:`, `fix:`, `chore:`, `refactor:`), committed
straight to `main`. Commit or push only when asked.
