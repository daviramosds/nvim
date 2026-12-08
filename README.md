# nvim

Neovim config on top of [LazyVim](https://github.com/LazyVim/LazyVim).

## Install

```sh
git clone https://github.com/daviramosds/nvim ~/.config/nvim
cd ~/.config/nvim && ./setup.sh   # installs neovim, JetBrainsMono Nerd Font, plugins
```

Or bootstrap on a fresh machine in one line:

```sh
bash <(curl -fsSL https://raw.githubusercontent.com/daviramosds/nvim/main/setup.sh)
```

Plugins bootstrap on first launch (or via `setup.sh`), pinned by `lazy-lock.json`.

## What differs from the starter

| Where | What |
|---|---|
| `colors/midnight.lua` | Midnight colorscheme (same palette as the Orca/VS Code/WezTerm theme), native (no plugin) |
| `colors/min-dark.lua` | Previous dark colorscheme, kept as an alternative |
| `lua/plugins/colorscheme.lua` | Sets `midnight` as default |
| `lua/config/options.lua` | `pumblend=0`, absolute line numbers |
| `lua/config/autocmds.lua` | Spell-check off, keeps soft wrap in text/markdown |

## Upstream

Cloned from the [LazyVim starter](https://github.com/LazyVim/starter), kept as the `upstream` remote:

```sh
git fetch upstream && git merge upstream/main
```
