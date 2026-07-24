# nvim

Neovim config on top of [LazyVim](https://github.com/LazyVim/LazyVim).

## Install

```sh
git clone https://github.com/davirdsousa/nvim ~/.config/nvim
nvim
```

Plugins bootstrap on first launch, pinned by `lazy-lock.json`.

## What differs from the starter

| Where | What |
|---|---|
| `colors/min-dark.lua` | Custom dark colorscheme, native (no plugin) |
| `lua/plugins/colorscheme.lua` | Sets `min-dark` as default |
| `lua/config/options.lua` | `pumblend=0`, absolute line numbers |
| `lua/config/autocmds.lua` | Spell-check off, keeps soft wrap in text/markdown |

## Upstream

Cloned from the [LazyVim starter](https://github.com/LazyVim/starter), kept as the `upstream` remote:

```sh
git fetch upstream && git merge upstream/main
```
