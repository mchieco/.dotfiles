# Dotfiles

This setup uses [mise bootstrap](https://mise.jdx.dev/bootstrap.html) to install
tools and packages and link configuration files on macOS.

## Layout

- `mise/config.toml` declares mise settings, tools, bootstrap packages, and
  dotfile links.
- `zsh/`, `git/`, `zed/`, and the other application directories contain the
  source configuration files.
- `~/.config/mise` links to `~/dev/personal/dotfiles/mise`. The entire directory is mise's
  global configuration, so additional mise config files placed there are
  available globally.

## Bootstrap a Mac

These steps assume an Apple silicon Mac. Before starting, make sure the dotfiles
repository has been pushed and is accessible to Git, and sign in to the App Store
with an account that owns the configured apps.

Install [mise](https://mise.jdx.dev/installing-mise.html) and add it to the
current shell's `PATH`:

```sh
curl -fsSL https://mise.run | sh
export PATH="$HOME/.local/bin:$PATH"
mise --version
```

Clone and apply the configuration:

```sh
mise bootstrap --from https://github.com/mchieco/.dotfiles.git --from-dir ~/dev/personal/dotfiles --config-dir mise
```

Mise clones the repository to `~/dev/personal/dotfiles`, links `~/.config/mise` to its
`mise/` directory, and applies the declared bootstrap configuration. Open a new
terminal afterward to load the shell configuration.

Mise installs the configured Homebrew packages without requiring Homebrew itself.
The shell configuration adds the Homebrew prefix to `PATH`.

After the checkout exists, preview dotfile changes or apply them again with:

```sh
mise bootstrap --only dotfiles --dry-run
mise bootstrap --only dotfiles
```

To fast-forward the linked checkout and reapply the bootstrap, use
`mise bootstrap --update`.

### Mac App Store apps

Mise manages `mas` as a tool and uses it to install apps from the Mac App
Store. Sign in to the App Store with an Apple Account that has already purchased the apps.
A post-tools hook applies App Store packages after mise installs `mas`.

### macOS preferences

Preferences are declared in `mise/config.toml` and applied during bootstrap.
To inspect or apply them separately:

```sh
mise bootstrap macos defaults status
mise bootstrap --only macos-defaults --dry-run
mise bootstrap --only macos-defaults
```

## Git identities

Git selects the personal identity for repositories under `~/dev/personal/` and
the work identity for repositories under `~/dev/work/`. Create those parent
directories as needed. Git requires an explicitly configured identity outside
those paths.

The work identity is deliberately not in this repository. On each Mac, create
it locally with the appropriate name and work email:

```sh
mkdir -p ~/.config/git
git config --file ~/.config/git/work.gitconfig user.name "YOUR NAME"
git config --file ~/.config/git/work.gitconfig user.email "YOUR WORK EMAIL"
```

Commit emails are recorded in commit metadata. GitHub authentication is
separate: `gh auth switch` changes the active account, not the commit identity.

Git opens Vim for commit and merge messages; use `:wq` to save and exit or `:cq`
to abort. Diffbandit remains the configured diff and merge tool.
