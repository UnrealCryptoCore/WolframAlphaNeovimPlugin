# WolframAlpha Neovim Plugin

Small neovim plugin which allows to select text, send it to the wolframalpha-api and show the result.

## Installation
### Packer.nvim
```lua
use('unrealcryptocore/wolframalphaneovimplugin')
```

## Setup

```lua
vim.keymap.set("v", "<leader>wa", "<cmd>AskWAHl<CR>")
```

## Commands
- AskWA <question>
    Sends the question to wolfram alpha
- AskWAHl
    Sends the selected text to wolfram alpha
