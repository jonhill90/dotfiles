# dotfiles: agent orientation

*(`CLAUDE.md` is a symlink to this file; edit `AGENTS.md` only.)*

**What this is:** macOS workstation dotfiles managed with GNU Stow (`zsh`, Neovim/LazyVim, `tmux`, `herdr`, `rex`, AeroSpace, Ghostty, Karabiner, Starship, VSCode, PowerShell, and Homebrew `Brewfile`). Follows `central-hub STD-0009` (`dotfiles` archetype).

## Hard Rules

1. **GNU Stow target layout.** Each top-level package mirrors `$HOME` (`stow --target="$HOME" <package>`). Note exceptions: `aerospace/.aerospace.toml` links directly to `~/.aerospace.toml` (not `~/.config/`), and `vscode/` uses OS-specific symlinks handled by `install.sh`.
2. **Never commit machine-local overrides or secrets (`central-hub D-0013`).** Keep `~/.gitconfig.local`, `~/.zshrc.local`, `~/.tmux.conf.local`, tokens, personal emails, internal hostnames, and private keys out of git.
3. **Preserve pinned themes and external dependencies.** `tmux-tokyo-night` is intentionally pinned to `v1.11.0`; do not upgrade it silently. Homebrew, Oh My Zsh, and TPM are external dependencies installed outside Stow.
4. **Update `Brewfile` and `install.sh` deliberately.** Add or remove Homebrew entries cleanly in `Brewfile` and keep `install.sh` idempotent.
5. **Keep reference docs under `docs/reference/`.** Put keyboard shortcuts and tool guides under `docs/reference/` and link them from [docs/reference/README.md](docs/reference/README.md) and [README.md](README.md).
6. **Branch + PR discipline.** Work on a short-lived branch, keep commits SSH-signed with zero `Co-authored-by` trailers, and run syntax checks before merging.

## Where to Look

| Need | Location |
|---|---|
| Human overview, stack, installation, and keybinds | [README.md](README.md) |
| Reference shortcut and motion guides | [docs/reference/README.md](docs/reference/README.md) |
| Automated Stow and VSCode installer | `install.sh` |
| Homebrew package manifest | `Brewfile` |
| Shell, editor, multiplexer, and window-manager packages | `zsh/`, `nvim/`, `tmux/`, `herdr/`, `rex/`, `aerospace/`, `ghostty/`, `karabiner/`, `starship/`, `vscode/`, `git/`, `powershell/` |

## Validation

```bash
bash -n install.sh
zsh -n zsh/.zshrc
```
